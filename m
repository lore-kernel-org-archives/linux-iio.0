Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.24
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797344350;
	b=xhCqKcih8UjQnujPQ4bCyRvvKrcjoxbm/oaH5UjUM/84ECrLPe+Dj8Sv9FSFuEIevqIZ
	 unc3KE5LewUYopWaYb1UC2kz1VUviFId675ve6/VBjhkki4kBWiwnunY2ucI73pDEBV54
	 9fd7JsAnX3aTNCYzRVUbcJrt1xwrJ8Kur2OawpkQDqW8MjhTBrw5llF9L64J838B0TdYm
	 BiVuF425NIvVsOuK56ioLfpJ1cd7PM+Tjr2VeouPgo6N8bwNDiEA4cOwA6BFtoj+ZbELQ
	 5hH/G4UcYoluRbcH/Um9/9LYMN6KFMOjOFwtDjPju52OL03SQjG4bz272HRzf5XJVtQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344350;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:Content-Type:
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
	bh=RN4E9X+ug0tuplUaUl7vL6oLMXHtmKD9VxCH8r2Xs7A=;
	b=sqXyXa5b/5RkHOFRM+AoeVntZ/LMzno+VhNmEuwcdpGDNUs2gUhGfmWp+kexegT1mAHi
	 32mAFWHk8gXlS2DqtXXJ35O1HhDTfrB8hO3Knoz0SAfust2jq7A3CAj7lN5QiHd/GiLe6
	 1V71uahXl3CZEnfHp6BY9HtmBK+iMduxGjDA1RBaWeQLCRcOamq5/paUb0a0/8p01kCzz
	 nf6LhTdi9rY7MD7lv6WJSI5F+GgnbytveyUH4PlbgUy80O3JFMjFP6dg90VRqvKqe/3h+
	 myne07QVXAMKpO/OqqvSC/8iFxF0aZzOVTTgkwD378SLZuNvhO6FE+d3fhquQ9mbgRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b="Jse/htx8";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.24
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010024.outbound.protection.outlook.com [52.101.228.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97A54606A689;
	Tue, 15 Dec 2026 14:19:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97A54606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=Jse/htx8
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cNbdRhd1mb1b5TUn4A7f11vZVduuLX4zafWjOom57Vdt/Ji59T+wBH5vKfh0wcOkRd1J9cOE3naU2vDzrQcAIhijcS/XRfJ4J0kedeS4NN+At/WM+1Kmx3AjTywE1rCEYTEERWu83gu0Zm8CrZqQLrP2uz7eHAAmr4XMjKfkAhXRN0p3KPANRb4ihxHHrHvD0Bvv7PmGtEPCSeKYlB7JMBsJepAfrclgGn818eopvtaShk0dZFO49HZKdwOg01tGn7Sf7va+NyRvZuwrtHNvtlU8GtzLfWcfSUS6EWO8NmO6TMgK5qHpgdS8pAn2cTONQH2v8NfAYZdqKNx0zaP7mw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RN4E9X+ug0tuplUaUl7vL6oLMXHtmKD9VxCH8r2Xs7A=;
 b=GHGyO2Q8mEga5DGb4aBoYBoJuW0K33FkST+/N7NZRAfddaV2KhJuQmhiC5tmM/YojwFRqvkXm3d8BZXyJH23xFXVpq1DNKCXDG3KWaPgoaM4lBPPXgBhLOblKyeOAX+RJyebGeG/pfNgbDrJ0tlOVnbvyAV+Xvs7OFsamKJk0rIOd2X2nZjQut+WofeLcAvSvUymF6eWeb0y6oorPaJi6/hefvfCQXb9Bdfp2mz5zfLZ/6Dh/PZ6FBEg1aUOmWsFJUSOCTGuzSoljKzNl2mR0pLfMnQGmKVlnbp2mG1fCaQCQiwIeVUSPyX0Ev8E33Ug+fu9DujNnufyprJ50T9QpQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RN4E9X+ug0tuplUaUl7vL6oLMXHtmKD9VxCH8r2Xs7A=;
 b=Jse/htx8lPGdnJmCngTm4EAtRi8HaP2OEeLW+tBqM7XGk5CnMI4XPkuFJn7VcFmy7TwDVd8hykhNcBU5xVaZzaB+cG47BVci20ts9rfGBxtE83FSI2OgredLDlETjQmgk5SsjvvZIW1iPVbaKDUm/sAI5QryU1cOHwIkbc/Ho4Y=
Received: from TYCPR01CA0189.jpnprd01.prod.outlook.com (2603:1096:400:2b0::14)
 by OSCPR01MB14741.jpnprd01.prod.outlook.com (2603:1096:604:3ab::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 15 Dec
 2026 14:19:04 +0000
Received: from TY1PEPF00046B4D.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:2b0:cafe::10) by TYCPR01CA0189.outlook.office365.com
 (2603:1096:400:2b0::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 14:19:04 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay004p.adwin.renesas.com; pr=E
Received: from ejcrelay004p.adwin.renesas.com (8.62.32.50) by
 TY1PEPF00046B4D.mail.protection.outlook.com (10.167.253.37) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Tue, 15 Dec 2026 14:19:04 +0000
Received: from demon-pc.adwin.renesas.com (unknown [10.226.93.56])
	by ejcrelay004p.adwin.renesas.com (Postfix) with ESMTP id F278C30002B7;
	Tue, 15 Dec 2026 23:19:01 +0900 (JST)
From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
To: William Breathitt Gray <wbg@kernel.org>,
	Biju Das <biju.das.jz@bp.renesas.com>
Cc: linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Subject: [PATCH v6 17/19] Documentation: ABI: move cascade_counts_enable to obsolete
Date: Tue, 15 Dec 2026 16:16:53 +0200
Message-ID: <20261215141655.768327-18-cosmin-gabriel.tanislav.xa@renesas.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215141655.768327-1-cosmin-gabriel.tanislav.xa@renesas.com>
References: <20261215141655.768327-1-cosmin-gabriel.tanislav.xa@renesas.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TY1PEPF00046B4D:EE_|OSCPR01MB14741:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: fa0826b9-5ae6-4c9f-11a6-08df5ab65fb2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|18002099003|22082099003|10067099003|261021121427099003|261022105027099003|261021123027099003|261026140227099003|261026121527099003|261009223027099003|261028144727099003|261102123227099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	JDy7xIUx45+e2QkPKD1ntry7swzJIo1BSOWkY6RhEWDyqGpW/cHskqYQp/dSmvBX5lSarcDVREmVdmFQduwGp7qaKtobU1iVadofFq8SKERyv/ZnZiFgyo2Y9UwE9gQdIwezYIqbhC+rQkFqdBDcYTgxnUNgahz0P2B2dqByLF90AmsFhSCk+XuGxbcO1DzjsWMR2pWeTaGSI8K4mMW27WDG4GEsCMaXoj/+V1VGR5BMzOMpXu2i0O+x54BRfhftPkwGKrs3MQlZdr6cBgbOYDYuxAGp1XESnC+tUpqJQRPKi0In3K9oOlxUt0enKgGL6tKyn1Zwgp7aGt/Pkn53NV8hrB73C3XuY5wcd31MKpNrfsomxzGTs1BG7JhFX+UQ10u6DyyLCBStwE10SXWaQpbI//cKHHkr8xqaUfRXTZgecR71V5PwiXJLi+pgIbKwwL9HsvUrbapYDOK4+6keT6PSO4bn5SU7X2S3SEf5zxl0UvYtgGZnM6fUVCn9245W6KQdePkU1A5ZndhZQyau3HIgd2UgMYXaz29kRceYNyUiA9nvG3o4ho3YvTVJ9E6AkRfQbHNcPLXK5FOx3ZDcYJojBuTYxt1o/+c9TLPElOD1gFQq5AXJ9EmS1wON9xq1z9rYNRW5a0wurjpfJxU6RmqIzeK9fKqlNXO/tYQWIBSpldHl0VEYSX/6aWnWC8VFOYmLDwR0h+J9acrUMxpcEg==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay004p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(18002099003)(22082099003)(10067099003)(261021121427099003)(261022105027099003)(261021123027099003)(261026140227099003)(261026121527099003)(261009223027099003)(261028144727099003)(261102123227099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	WCVlT7WUmy3v2FDqVSHsQGzqJ+SdtOOoZH8mwAif6sbrbw1sbzrm5OH7f78ze1EottWKiuoFS0GnXxl/QhXViDxJ6M9864/T87WoTulXX1nee0UFM8kGgXM/qDesl8DmkpsEwlyzFHo23xBwyHbX+oaKxrN713RwY5C6ZeRcZxdATEVGaSLGn8pgrbunBdHzi6XoOFD48kNEUnFeT1GXh/oikMTKwu85FfdDALqOns4mKPvuq538n1ULi64PtfwqIaL6/6mTRB4YUiiJYJu6p+zqXq6LaX0D2jKYt6d27WVWGq/rLIF2ZEcBm53trnC3psSXc4vMnhYAZ5H5tfVPpznyrt599V3+zzGK3i2ElPlwjtwpQSQLh3M1++/Y9SA905DdpNel7ahCcJjXo0f/SCSsVxdtAPc+aUveJ4u3SxjiMfT4N9e/6JkZz0LGlnSq
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 14:19:04.5436
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fa0826b9-5ae6-4c9f-11a6-08df5ab65fb2
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay004p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: TY1PEPF00046B4D.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSCPR01MB14741

Only the rz-mtu3-cnt driver provides cascade_counts_enable. The driver
now handles count cascading automatically, so writing the attribute
has no effect.

Move its entry and the entry for its component ID to obsolete, and
document its current behavior. Keep the attribute for backwards
compatibility.

Signed-off-by: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Reviewed-by: Biju Das <biju.das.jz@bp.renesas.com>
---

V6:
 * collect Reviewed-by from Biju Das
 * move cascade_counts_enable_component_id documentation to the
   obsolete ABI

V5:
 * move cascade_counts_enable documentation to the obsolete ABI

V4:
 * new patch

 Documentation/ABI/obsolete/sysfs-bus-counter | 18 ++++++++++++++++++
 Documentation/ABI/testing/sysfs-bus-counter  |  9 ---------
 MAINTAINERS                                  |  1 +
 3 files changed, 19 insertions(+), 9 deletions(-)
 create mode 100644 Documentation/ABI/obsolete/sysfs-bus-counter

diff --git a/Documentation/ABI/obsolete/sysfs-bus-counter b/Documentation/ABI/obsolete/sysfs-bus-counter
new file mode 100644
index 000000000000..121cca85bb0d
--- /dev/null
+++ b/Documentation/ABI/obsolete/sysfs-bus-counter
@@ -0,0 +1,18 @@
+What:		/sys/bus/counter/devices/counterX/cascade_counts_enable
+KernelVersion:	6.4
+Contact:	linux-iio@vger.kernel.org
+Description:
+		This attribute is deprecated and has no effect. Reading it
+		returns the last value written. It previously enabled count
+		cascading, which the driver now handles automatically. The
+		attribute is kept for backwards compatibility.
+
+		Valid attribute values are boolean.
+
+What:		/sys/bus/counter/devices/counterX/cascade_counts_enable_component_id
+KernelVersion:	6.4
+Contact:	linux-iio@vger.kernel.org
+Description:
+		Read-only attribute that indicates the component ID of the
+		cascade_counts_enable extension. It is obsolete together with
+		cascade_counts_enable.
diff --git a/Documentation/ABI/testing/sysfs-bus-counter b/Documentation/ABI/testing/sysfs-bus-counter
index 3e7eddd8aff3..b937006de48d 100644
--- a/Documentation/ABI/testing/sysfs-bus-counter
+++ b/Documentation/ABI/testing/sysfs-bus-counter
@@ -1,11 +1,3 @@
-What:		/sys/bus/counter/devices/counterX/cascade_counts_enable
-KernelVersion:	6.4
-Contact:	linux-iio@vger.kernel.org
-Description:
-		Indicates the cascading of Counts on Counter X.
-
-		Valid attribute values are boolean.
-
 What:		/sys/bus/counter/devices/counterX/external_input_phase_clock_select
 KernelVersion:	6.4
 Contact:	linux-iio@vger.kernel.org
@@ -307,7 +299,6 @@ Contact:	linux-iio@vger.kernel.org
 Description:
 		This attribute indicates the number of overflows of count Y.
 
-What:		/sys/bus/counter/devices/counterX/cascade_counts_enable_component_id
 What:		/sys/bus/counter/devices/counterX/external_input_phase_clock_select_component_id
 What:		/sys/bus/counter/devices/counterX/countY/capture_component_id
 What:		/sys/bus/counter/devices/counterX/countY/ceiling_component_id
diff --git a/MAINTAINERS b/MAINTAINERS
index 857ad039c997..08126e4b7f98 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -7020,6 +7020,7 @@ M:	William Breathitt Gray <wbg@kernel.org>
 L:	linux-iio@vger.kernel.org
 S:	Maintained
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/wbg/counter.git
+F:	Documentation/ABI/obsolete/sysfs-bus-counter
 F:	Documentation/ABI/testing/sysfs-bus-counter
 F:	Documentation/driver-api/generic-counter.rst
 F:	drivers/counter/
-- 
2.56.1
