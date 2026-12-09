USE [ProcurementCI]
GO
/****** Object:  Table [dbo].[buyer_master]    Script Date: 9.12.2026 13:35:55 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[buyer_master](
	[buyer_id] [nvarchar](50) NOT NULL,
	[buyer_name] [nvarchar](50) NOT NULL,
	[team] [nvarchar](50) NOT NULL,
 CONSTRAINT [PK_buyer_master] PRIMARY KEY CLUSTERED
(
	[buyer_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[goods_receipts]    Script Date: 9.12.2026 13:35:55 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[goods_receipts](
	[gr_id] [nvarchar](50) NOT NULL,
	[po_id] [nvarchar](50) NOT NULL,
	[receipt_date] [date] NOT NULL,
	[received_quantity] [smallint] NOT NULL,
	[rejected_quantity] [tinyint] NOT NULL,
	[accepted_quantity] [smallint] NOT NULL,
 CONSTRAINT [PK_goods_receipts] PRIMARY KEY CLUSTERED
(
	[gr_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[material_master]    Script Date: 9.12.2026 13:35:55 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[material_master](
	[material_id] [nvarchar](50) NOT NULL,
	[material_category] [nvarchar](50) NOT NULL,
	[criticality] [nvarchar](50) NOT NULL,
	[standard_unit_price] [float] NOT NULL,
 CONSTRAINT [PK_material_master] PRIMARY KEY CLUSTERED
(
	[material_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[plant_master]    Script Date: 9.12.2026 13:35:55 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[plant_master](
	[plant_id] [int] NOT NULL,
	[plant_name] [nvarchar](50) NOT NULL,
 CONSTRAINT [PK_plant_master] PRIMARY KEY CLUSTERED
(
	[plant_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[supplier_master]    Script Date: 9.12.2026 13:35:55 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[supplier_master](
	[supplier_id] [int] NOT NULL,
	[supplier_name] [nvarchar](50) NOT NULL,
	[country] [nvarchar](50) NOT NULL,
	[supplier_category] [nvarchar](50) NOT NULL,
 CONSTRAINT [PK_supplier_master] PRIMARY KEY CLUSTERED
(
	[supplier_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[purchase_orders]    Script Date: 9.12.2026 13:35:55 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[purchase_orders](
	[po_id] [nvarchar](50) NOT NULL,
	[po_date] [date] NOT NULL,
	[supplier_id] [int] NOT NULL,
	[material_id] [nvarchar](50) NOT NULL,
	[plant_id] [int] NOT NULL,
	[buyer_id] [nvarchar](50) NOT NULL,
	[quantity] [smallint] NOT NULL,
	[unit_price] [float] NOT NULL,
	[currency] [nvarchar](50) NOT NULL,
	[requested_delivery_date] [date] NOT NULL,
	[confirmed_delivery_date] [date] NOT NULL,
	[actual_delivery_date] [date] NOT NULL,
	[approval_days] [tinyint] NOT NULL,
	[status] [nvarchar](50) NOT NULL,
	[po_value] [float] NOT NULL,
 CONSTRAINT [PK_purchase_orders] PRIMARY KEY CLUSTERED
(
	[po_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  View [dbo].[vw_Procurement_PO_KPI]    Script Date: 9.12.2026 13:35:55 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   VIEW [dbo].[vw_Procurement_PO_KPI]
AS
WITH ReceiptSummary AS (
    SELECT
        po_id,
        MAX(receipt_date) AS last_receipt_date,
        SUM(received_quantity) AS total_received_quantity,
        SUM(accepted_quantity) AS total_accepted_quantity,
        SUM(rejected_quantity) AS total_rejected_quantity
    FROM dbo.goods_receipts
    GROUP BY po_id
)
SELECT
    -- Sipariş ve boyut bilgileri
    po.po_id,
    po.po_date,
    po.status,
    po.supplier_id,
    s.supplier_name,
    s.country AS supplier_country,
    s.supplier_category,
    po.material_id,
    m.material_category,
    m.criticality,
    po.plant_id,
    pl.plant_name,
    po.buyer_id,
    b.buyer_name,
    b.team AS buyer_team,
    -- Sipariş bilgileri
    po.quantity AS ordered_quantity,
    po.unit_price,
    po.currency,
    po.po_value,
    -- Teslimat tarihleri
    po.requested_delivery_date,
    po.confirmed_delivery_date,
    po.actual_delivery_date,
    rs.last_receipt_date,
    -- Teslimat performansı
    CASE
        WHEN po.confirmed_delivery_date IS NOT NULL
         AND po.actual_delivery_date IS NOT NULL
        THEN DATEDIFF(DAY, po.confirmed_delivery_date, po.actual_delivery_date)
        ELSE NULL
    END AS delivery_delay_days,
    -- Zamanında teslimat: yalnızca Closed siparişler değerlendirilir
    CASE
        WHEN po.status = 'Closed'
         AND po.confirmed_delivery_date IS NOT NULL
         AND po.actual_delivery_date IS NOT NULL
         AND po.actual_delivery_date <= po.confirmed_delivery_date
        THEN 1
        WHEN po.status = 'Closed'
         AND po.confirmed_delivery_date IS NOT NULL
         AND po.actual_delivery_date IS NOT NULL
        THEN 0
        ELSE NULL
    END AS on_time_flag,
    -- Teslim alınan miktarlar
    COALESCE(rs.total_received_quantity, 0) AS received_quantity,
    COALESCE(rs.total_accepted_quantity, 0) AS accepted_quantity,
    COALESCE(rs.total_rejected_quantity, 0) AS rejected_quantity,
    -- Sipariş miktarının ne kadarı teslim alındı?
    CAST(100.0 * COALESCE(rs.total_received_quantity, 0) / NULLIF(po.quantity, 0) AS DECIMAL(10, 2)) AS received_quantity_pct,
    -- Sipariş miktarının ne kadarı kabul edildi?
    CAST(100.0 * COALESCE(rs.total_accepted_quantity, 0) / NULLIF(po.quantity, 0) AS DECIMAL(10, 2)) AS accepted_quantity_pct,
    -- Teslim alınan miktarın ne kadarı reddedildi?
    CAST(100.0 * COALESCE(rs.total_rejected_quantity, 0) / NULLIF(rs.total_received_quantity, 0) AS DECIMAL(10, 2)) AS rejection_rate_pct,
    -- İptal siparişleri miktar tamamlama değerlendirmesinden çıkar
    CASE
        WHEN po.status = 'Cancelled' THEN NULL
        WHEN COALESCE(rs.total_received_quantity, 0) >= po.quantity THEN 1
        ELSE 0
    END AS is_fully_received,
    -- Veri kalitesi göstergesi
    CASE
        WHEN po.po_value IS NULL THEN 'Missing PO Value'
        WHEN ABS(po.po_value - po.quantity * po.unit_price) < 0.01 THEN 'Match'
        WHEN ABS(po.po_value * 10.0 - po.quantity * po.unit_price) < 0.01 THEN 'Possible 10x Value Error'
        ELSE 'Other Mismatch'
    END AS po_value_quality_flag
FROM dbo.purchase_orders AS po
LEFT JOIN ReceiptSummary AS rs ON po.po_id = rs.po_id
LEFT JOIN dbo.supplier_master AS s ON po.supplier_id = s.supplier_id
LEFT JOIN dbo.material_master AS m ON po.material_id = m.material_id
LEFT JOIN dbo.plant_master AS pl ON po.plant_id = pl.plant_id
LEFT JOIN dbo.buyer_master AS b ON po.buyer_id = b.buyer_id;
GO
/****** Object:  View [dbo].[vw_Procurement_Approval]    Script Date: 9.12.2026 13:35:55 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   VIEW [dbo].[vw_Procurement_Approval]
AS
SELECT
    po.po_id,
    po.plant_id,
    pl.plant_name,
    po.buyer_id,
    b.buyer_name,
    po.material_id,
    m.material_category,
    po.supplier_id,
    s.supplier_name,
    po.po_date,
    po.approval_days,
    po.status
FROM dbo.purchase_orders AS po
LEFT JOIN dbo.plant_master AS pl ON po.plant_id = pl.plant_id
LEFT JOIN dbo.buyer_master AS b ON po.buyer_id = b.buyer_id
LEFT JOIN dbo.material_master AS m ON po.material_id = m.material_id
LEFT JOIN dbo.supplier_master AS s ON po.supplier_id = s.supplier_id;
GO
/****** Object:  Table [dbo].[calendar]    Script Date: 9.12.2026 13:35:55 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[calendar](
	[date] [date] NOT NULL,
	[year] [smallint] NOT NULL,
	[month] [tinyint] NOT NULL,
	[month_name] [nvarchar](50) NOT NULL,
	[quarter] [tinyint] NOT NULL,
	[year_month] [nvarchar](50) NOT NULL,
 CONSTRAINT [PK_calendar] PRIMARY KEY CLUSTERED
(
	[date] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[goods_receipts] WITH CHECK ADD CONSTRAINT [FK_goods_receipts_purchase_orders] FOREIGN KEY([po_id])
REFERENCES [dbo].[purchase_orders] ([po_id])
GO
ALTER TABLE [dbo].[goods_receipts] CHECK CONSTRAINT [FK_goods_receipts_purchase_orders]
GO
ALTER TABLE [dbo].[purchase_orders] WITH CHECK ADD CONSTRAINT [FK_purchase_orders_buyer] FOREIGN KEY([buyer_id])
REFERENCES [dbo].[buyer_master] ([buyer_id])
GO
ALTER TABLE [dbo].[purchase_orders] CHECK CONSTRAINT [FK_purchase_orders_buyer]
GO
ALTER TABLE [dbo].[purchase_orders] WITH CHECK ADD CONSTRAINT [FK_purchase_orders_material] FOREIGN KEY([material_id])
REFERENCES [dbo].[material_master] ([material_id])
GO
ALTER TABLE [dbo].[purchase_orders] CHECK CONSTRAINT [FK_purchase_orders_material]
GO