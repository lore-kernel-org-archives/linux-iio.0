Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.62.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797920868;
	b=5EE2oDtneZkaZGqsZOe5LBP0Y0y2xvkFJiR6vrEQpf3ca+85n5U+lFxubLzhe5Gk/9LK
	 JOVj5RZADxMmbxt0wC7fBdEaI2ozTH/VF3uo0xhCA9Ok9JeeFvE1OD2RUMMeFapGc2mg8
	 dBGK3rRdV+PfDbkFcyIoHng95LC59t9UET1Cg/fjIZO/cuezJ+JKbwXnFMWuMfOJArluo
	 Pzm96/Z8ZKyu08SxB0/65rizP67jyl+5BkQxGE9RSRIHX35vsqKTuH/4St+W9+S5Pi7wQ
	 r4gGc0HsbZhZUf0V66RberxTPk/6I34zkOPz2HXBHYBJ8+6Kc193hsU9P0HW/dSSfMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797920868;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=eGZ6kabVd5g0bn6Wp57BjVFXYvc4T0uU3MShMkDpr+M=;
	b=tUnywmL8Ir8/SW97aX+X6bCOe1Xk4X7Nb0mNc+3jDGaHRQKMiRRs+Ji92IGydcVoj4vT
	 YpBACirhdaRliDWThkERwnpC/oAdY2/bFyJbFVO+X38W0Iol/UFFGri5g4vTA3GaAVpuA
	 eZLBnmMOArACkozhx6fUeOEmK45NjMWz1+81OOegW1dzwBQePfNmjvrdUTBPoCQCqvqqE
	 Or9+nxllS8qclz7iaptrPTHW3M+DEiFputCkZUVkAUd3VtktdvP80HXa8dA+mRN1zVBxB
	 yZdb5F6EO5EK+aEzho2SurFAZWX0UlE0sR0xrDN+zfLrcjQst9g02w5CTz24Ya5tefA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=KHUqgxk4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.62.26
Received: from DM5PR21CU001.outbound.protection.outlook.com (mail-centralusazon11011026.outbound.protection.outlook.com [52.101.62.26])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF5F0606A337;
	Tue, 22 Dec 2026 06:27:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF5F0606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=KHUqgxk4
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CJw1aztpW+jAANXimj2UAKCaXYPVl78SnycKIceJ8RyGRDdEZQpNxJAe8Y49kzDi7rwNLB4+rkoyKsVimWzQWnjw8oS+a9Df38VtOxXYjjRJcT6UGVYM8qVmh/8/tvl7jC/bDEuj2J6lY+dm4xcLXmZxbext9B8KNzfJPkyGYD9OXI9j0HBXTKubRMs4HQ3FM8Frszrt6pCWJpSQ6BFPKyvFxCABDiSNI1bGtvoXP9cXlB8IAZxxDTGQ75c57OOKXiOy/CsycZaiO3ZrqcUtIPmx2M5PueoSRjNWBCF35ob94+dNS7mlGLrqluS67Pa7axwA4CgmrbzqdDcQtYziKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eGZ6kabVd5g0bn6Wp57BjVFXYvc4T0uU3MShMkDpr+M=;
 b=dvByhUZQBxDMUOQoCDfILRQM+1zwR+i5Xx11u0RlpTxKHprgLtAgjNGuZg3Ow5nkOrtjOJmWTL4wD8kLOnXb7tiG+JlKvz5kyEs3qWRw2wA3PhtwunzvAf3Yb+VlxCdaXPBuvFd/nBUFi0GbGas/GQ7XoPdujA3aupvjTwiCVPS38vzRVEfT0hIyAMiC6j1ivIw3bS7SAHZU4SvooPYkvM2bnHBY48ftkWSzrSs1H2PRFj16odc4kNOPTkj1tCM/3P3rLj0bT1BQdKpC68JyB7CYCnW/L1t4G5aI1fzlwTmiVyZaXN0jq0gZpeQjX3LKVAzBvmMUQ8Suj07XJ8dAwA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eGZ6kabVd5g0bn6Wp57BjVFXYvc4T0uU3MShMkDpr+M=;
 b=KHUqgxk4+b6l2AxY5QgNVE+wWZBOSqvAVwxYbN8MvWppgz4frPYHsNoeonzUGUCYj/Zj3X5Gsk8OOFk1mQCMKFpeuqirdNNcK1O8Z/mGC6Fw9NT3XwhpICA18rTjkGM4WS6qUkBSfffXMIfOhvnl98TmlnjQQZKoZaAr4VVWCPk=
Received: from BYAPR07CA0044.namprd07.prod.outlook.com (2603:10b6:a03:12b::40)
 by PH8PR12MB6770.namprd12.prod.outlook.com (2603:10b6:510:1c5::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Tue, 22 Dec
 2026 06:27:31 +0000
Received: from PH4PEPF0000B60D.namprd21.prod.outlook.com
 (2603:10b6:a03:12b:cafe::77) by BYAPR07CA0044.outlook.office365.com
 (2603:10b6:a03:12b::40) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend
 Transport; Tue, 22 Dec 2026 06:27:31 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 PH4PEPF0000B60D.mail.protection.outlook.com (10.167.243.88) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.0 via Frontend Transport; Tue, 22 Dec 2026 06:27:31 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 22 Dec
 2026 00:27:30 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 21 Dec
 2026 22:27:29 -0800
Received: from xhdappanad40.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 22 Dec 2026 00:27:26 -0600
From: Dileep Kumar Nagavarapu <dileepkumar.nagavarapu@amd.com>
To: Jonathan Cameron <jic23@kernel.org>, David Lechner
	<dlechner@baylibre.com>, =?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Michal Simek <michal.simek@amd.com>,
	Conall O'Griofa <conall.ogriofa@amd.com>
CC: <linux-iio@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <git@amd.com>, Dileep Kumar Nagavarapu
	<dileepkumar.nagavarapu@amd.com>, Sai Krishna Potthuri
	<sai.krishna.potthuri@amd.com>
Subject: [PATCH v7 1/4] iio: adc: xilinx-xadc: Add helper functions for the device setup
Date: Tue, 22 Dec 2026 11:56:51 +0530
Message-ID: <20261221-togreg-v7-1-543f4ae2a589@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261221-togreg-v7-0-543f4ae2a589@amd.com>
References: <20261221-togreg-v7-0-543f4ae2a589@amd.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH4PEPF0000B60D:EE_|PH8PR12MB6770:EE_
X-MS-Office365-Filtering-Correlation-Id: a293717f-9616-4b78-4924-08df5ff4a86c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|82310400026|1800799024|376014|23010399003|6133799003|10067099003|22082099003|261009223027099003|18002099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003|261026140227099003|261022075727099003|11063799006|56012099006|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	pxDW6Y6lRJ3FYmxnbtUvjfTs/JJSZ7LP+0FUMYOFXlMw1g3+NXQ+ATHCR+vgRfajP49LKjVYUk6yJaBMonyUqpcLluZrDXcOUDlYSNOwzezkywPzhDeYxJb7FDL/ZTwJ+1OihI66DfwpLewXs4aIiu09PXUuNq2AoPUYAl8qy8mT4pyZuBMYGjnu84qvEYjyaax42xsxu805LQJt21W7qgbp1nXnSDRn2tvSi8zLCsyaJxtFsHCGRDPUQ7KPdmS5g1OtVc8gEsTM6fcGKGgKyaDFgXKljeKdv5wfyc16pjYUwJlRv+PjyiWh91c0/MJObTWgi6Yvb3ETCXAUqEm+SAkdc49GRRsD8AdiCEbR+hdhz3rmqQFV73Xzqz6BmAMJTnwVBRkTw+cwLeGjm2F/DYGBh2il+9iJFR1Lg5fWuY5Lk82dHXr87f9m/3SkzUIZ9xxtaN/rmQrMpgeIleuwA7sp6S/LmwgZKajj2O/MCdA3YEVxoWeS4wqX8vCa6QUmO0t6JFOKVIbMcdRHagsvrem275ztUEpVwoN16uzURfM2gcDukrJNO5mV9+UtetEYvcQpueXY1soPuot4a4QuyaDqnjKBzh168o4bwOwolt2V/f5CZk16/jn2ZA50S+PsJ7ZCyljM1mDqsZsZdIWZB89BmQ++bfsew+Vv+DyQPmxnGU8KqMZcOTaQigkGKyrF8+JrXH6r6cgN1oATHGq2Ug==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(1800799024)(376014)(23010399003)(6133799003)(10067099003)(22082099003)(261009223027099003)(18002099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026140227099003)(261022075727099003)(11063799006)(56012099006)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	B0tihCizj1C7AbeFb9CM3REFig1JEnp2e22amibIG9/sjefF8esa8QVeL7DNLVKoGAEx8+TiKyG2nmoe/XZ6JirSlaaMjdoGkCcwaKCwmoLYdvdUDaIkkUou6WDy9svSYXKvZe98MH9OIkVLiMHxq77yGdARCriWs0Fkvxua/2i45TpmcTghOAHPfDnDcgxg8TrzJyr7u5auom37C58mUpjcz/GTB4sEECF49keurfMt1O+PL3Zrr9qgQ1DPz6wcrt9NkKKX2DdlyTMlWP84VX9CHUY+QD5xbaXHC405ZBbxys45nL734TuqhIC2yCoOlxZBRdthWm6Wj03hdtF8Mh3cSlfqfnYMrp5BY8h2lI6QO2vjy1giztVXPqqRhY2Ra+QKszXCn+wOIJ5s+th7g3Q9JgyIBNFqgfr0b8ZYXvONyttJ15MN1w3p9azQPMOC
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 06:27:31.0365
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a293717f-9616-4b78-4924-08df5ff4a86c
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH4PEPF0000B60D.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB6770

Refactor the platform driver probe function by extracting device
setup and configuration logic into reusable helper functions:
xadc_device_setup(): handles IIO device allocation and basic setup
xadc_device_configure(): handles device tree parsing and bipolar mask
configuration

Move the bipolar channel mask calculation immediately after
xadc_parse_dt(), as the channel information used to build
the mask is populated there and remains unchanged before it is consumed.

This refactoring reduces code duplication and prepares for sharing the
common setup logic between platform and I2C drivers.

Co-developed-by: Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>
Signed-off-by: Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>
Signed-off-by: Dileep Kumar Nagavarapu <dileepkumar.nagavarapu@amd.com>
---
 drivers/iio/adc/xilinx-xadc-core.c | 115 +++++++++++++++++++++++++------------
 1 file changed, 79 insertions(+), 36 deletions(-)

diff --git a/drivers/iio/adc/xilinx-xadc-core.c b/drivers/iio/adc/xilinx-xadc-core.c
index 8463b6268c89..60aa4e6ef52d 100644
--- a/drivers/iio/adc/xilinx-xadc-core.c
+++ b/drivers/iio/adc/xilinx-xadc-core.c
@@ -899,7 +899,7 @@ static int xadc_read_raw(struct iio_dev *indio_dev,
 			return ret;
 
 		val16 >>= chan->scan_type.shift;
-		if (chan->scan_type.sign == 'u')
+		if (chan->scan_type.format == IIO_SCAN_FORMAT_UNSIGNED_INT)
 			*val = val16;
 		else
 			*val = sign_extend32(val16, bits - 1);
@@ -949,6 +949,34 @@ static int xadc_read_raw(struct iio_dev *indio_dev,
 	}
 }
 
+static int xadc_setup_buffer_and_triggers(struct iio_dev *indio_dev, int irq)
+{
+	struct device *dev = indio_dev->dev.parent;
+	struct xadc *xadc = iio_priv(indio_dev);
+	int ret;
+
+	if (!(xadc->ops->flags & XADC_FLAGS_BUFFERED))
+		return 0;
+
+	ret = devm_iio_triggered_buffer_setup(dev, indio_dev, &iio_pollfunc_store_time,
+					      &xadc_trigger_handler, &xadc_buffer_ops);
+	if (ret)
+		return ret;
+
+	if (irq < 0)
+		return 0;
+
+	xadc->convst_trigger = xadc_alloc_trigger(indio_dev, "convst");
+	if (IS_ERR(xadc->convst_trigger))
+		return PTR_ERR(xadc->convst_trigger);
+
+	xadc->samplerate_trigger = xadc_alloc_trigger(indio_dev, "samplerate");
+	if (IS_ERR(xadc->samplerate_trigger))
+		return PTR_ERR(xadc->samplerate_trigger);
+
+	return 0;
+}
+
 static int xadc_write_samplerate(struct xadc *xadc, int val)
 {
 	unsigned long clk_rate = xadc_get_dclk_rate(xadc);
@@ -1036,7 +1064,7 @@ static const struct iio_event_spec xadc_voltage_events[] = {
 	.num_event_specs = ARRAY_SIZE(xadc_temp_events), \
 	.scan_index = (_scan_index), \
 	.scan_type = { \
-		.sign = 'u', \
+		.format = IIO_SCAN_FORMAT_UNSIGNED_INT, \
 		.realbits = (_bits), \
 		.storagebits = 16, \
 		.shift = 16 - (_bits), \
@@ -1056,7 +1084,8 @@ static const struct iio_event_spec xadc_voltage_events[] = {
 	.num_event_specs = (_alarm) ? ARRAY_SIZE(xadc_voltage_events) : 0, \
 	.scan_index = (_scan_index), \
 	.scan_type = { \
-		.sign = ((_addr) == XADC_REG_VREFN) ? 's' : 'u', \
+		.format = ((_addr) == XADC_REG_VREFN) ? \
+		IIO_SCAN_FORMAT_SIGNED_INT : IIO_SCAN_FORMAT_UNSIGNED_INT, \
 		.realbits = (_bits), \
 		.storagebits = 16, \
 		.shift = 16 - (_bits), \
@@ -1235,7 +1264,7 @@ static int xadc_parse_dt(struct iio_dev *indio_dev, unsigned int *conf, int irq)
 			continue;
 
 		if (fwnode_property_read_bool(child, "xlnx,bipolar"))
-			chan->scan_type.sign = 's';
+			chan->scan_type.format = IIO_SCAN_FORMAT_SIGNED_INT;
 
 		if (reg == 0) {
 			chan->scan_index = 11;
@@ -1272,6 +1301,39 @@ static const char *const xadc_type_names[] = {
 	[XADC_TYPE_US] = "xilinx-system-monitor",
 };
 
+static struct iio_dev *xadc_device_setup(struct device *dev, int size, enum xadc_type type)
+{
+	struct iio_dev *indio_dev;
+
+	indio_dev = devm_iio_device_alloc(dev, size);
+	if (!indio_dev)
+		return ERR_PTR(-ENOMEM);
+
+	indio_dev->name = xadc_type_names[type];
+	indio_dev->info = &xadc_info;
+	indio_dev->modes = INDIO_DIRECT_MODE;
+
+	return indio_dev;
+}
+
+static int xadc_device_configure(struct iio_dev *indio_dev, int irq,
+				 unsigned int *conf0, unsigned int *bipolar_mask)
+{
+	int ret;
+
+	ret = xadc_parse_dt(indio_dev, conf0, irq);
+	if (ret)
+		return ret;
+
+	*bipolar_mask = 0;
+	for (unsigned int i = 0; i < indio_dev->num_channels; i++) {
+		if (indio_dev->channels[i].scan_type.format == IIO_SCAN_FORMAT_SIGNED_INT)
+			*bipolar_mask |= BIT(indio_dev->channels[i].scan_index);
+	}
+
+	return 0;
+}
+
 static void xadc_cancel_delayed_work(void *data)
 {
 	struct delayed_work *work = data;
@@ -1293,15 +1355,19 @@ static int xadc_probe(struct platform_device *pdev)
 
 	ops = device_get_match_data(dev);
 	if (!ops)
-		return -EINVAL;
+		return -ENODEV;
+
+	indio_dev = xadc_device_setup(dev, sizeof(*xadc), ops->type);
+	if (IS_ERR(indio_dev))
+		return PTR_ERR(indio_dev);
 
 	irq = platform_get_irq_optional(pdev, 0);
-	if (irq < 0 && (irq != -ENXIO || !(ops->flags & XADC_FLAGS_IRQ_OPTIONAL)))
+	if (irq == -EPROBE_DEFER)
 		return irq;
 
-	indio_dev = devm_iio_device_alloc(dev, sizeof(*xadc));
-	if (!indio_dev)
-		return -ENOMEM;
+	if (irq < 0)
+		if (irq != -ENXIO || !(ops->flags & XADC_FLAGS_IRQ_OPTIONAL))
+			return irq;
 
 	xadc = iio_priv(indio_dev);
 	xadc->ops = ops;
@@ -1314,30 +1380,13 @@ static int xadc_probe(struct platform_device *pdev)
 	if (IS_ERR(xadc->base))
 		return PTR_ERR(xadc->base);
 
-	indio_dev->name = xadc_type_names[xadc->ops->type];
-	indio_dev->modes = INDIO_DIRECT_MODE;
-	indio_dev->info = &xadc_info;
-
-	ret = xadc_parse_dt(indio_dev, &conf0, irq);
+	ret = xadc_device_configure(indio_dev, irq, &conf0, &bipolar_mask);
 	if (ret)
 		return ret;
 
-	if (xadc->ops->flags & XADC_FLAGS_BUFFERED) {
-		ret = devm_iio_triggered_buffer_setup(dev, indio_dev, &iio_pollfunc_store_time,
-						      &xadc_trigger_handler, &xadc_buffer_ops);
-		if (ret)
-			return ret;
-
-		if (irq > 0) {
-			xadc->convst_trigger = xadc_alloc_trigger(indio_dev, "convst");
-			if (IS_ERR(xadc->convst_trigger))
-				return PTR_ERR(xadc->convst_trigger);
-
-			xadc->samplerate_trigger = xadc_alloc_trigger(indio_dev, "samplerate");
-			if (IS_ERR(xadc->samplerate_trigger))
-				return PTR_ERR(xadc->samplerate_trigger);
-		}
-	}
+	ret = xadc_setup_buffer_and_triggers(indio_dev, irq);
+	if (ret)
+		return ret;
 
 	xadc->clk = devm_clk_get_enabled(dev, NULL);
 	if (IS_ERR(xadc->clk))
@@ -1383,12 +1432,6 @@ static int xadc_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
-	bipolar_mask = 0;
-	for (i = 0; i < indio_dev->num_channels; i++) {
-		if (indio_dev->channels[i].scan_type.sign == 's')
-			bipolar_mask |= BIT(indio_dev->channels[i].scan_index);
-	}
-
 	ret = xadc_write_adc_reg(xadc, XADC_REG_INPUT_MODE(0), bipolar_mask);
 	if (ret)
 		return ret;

-- 
2.44.4
