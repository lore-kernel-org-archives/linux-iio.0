Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.61
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796817695;
	b=1R3JqePVzjYO5baP1xRku25woNzmoqhCFcmhgP/Sl2bGjiJfOwDvqDz3cwWHsosxBZCH
	 AWsBlptNBrEiZjFiOcMJnn0DQAUCXY8KM6pZcwMd6iN+R8afGtnsbYWBM5PBMUmlZlibs
	 3EKV7YaEThZVdAsuRfQUcXIq5aQP4qGZDVCMINWWYO4a0t1tfSumEPOj4ta64ljOIAsG3
	 HT2DLHt4mJYe37h0BQ3cg2UQBkd0LcVNWLbaCOu4fhpJYHzRuqILMTQcpUzM4q4y7HsPp
	 lIAul6vvfbJZVMjGQehH/02Md/UtMPbHRIJEArtrkBpK3gW69GBozyBDA0G5BTK67Eg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817695;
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
	bh=oSj45LYabSzsdjtMA04DXW06OY/9PMUlkSVOwUvmxr4=;
	b=DSgHAwmvo4+TSf4XaTN00VgRBfuKFv5C3oDVTwiqIqVhbKxLx8QLlefGkWyxpKQEXiAy
	 ZXINisxP8TNhG3yKwzosYdvcVl4X5zB7FBhyxtlEyzgaWvMblHK9OO4CdlXEFFmI1WoeF
	 vGBTySArM7djcAZS1rSmMWIU7oH+0hv8avQemtwBXLTjUF4CI5nuXt9DXeGI7lIaUmLLD
	 Lu0RNObpCS2lGzeZLIs7aNlXU+LAlMAAcL/9ssy8iGGg/PD3u//WyElUKFl6redvGVm2S
	 oxyt8pPItpEHBv7op+K9UCdF71YyXDWnD+BLO8DJJY0/LuXnm++PhnzgG2KfHWcr7vw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=CdiSz9fo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.61
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011061.outbound.protection.outlook.com [40.107.74.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5C87606A336;
	Wed,  9 Dec 2026 12:01:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5C87606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=CdiSz9fo
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rk7s0Nb1yj/X4wu/Q7Os032rBVw8t3eL5gnFoglq+eRFczmoYhJd42Xdm0I9mHIJK7OhSC/4jDFUMK81Y0MSJ601kcBJlrzQ6otNtQsS6aT0hGrXvGDbaqS6gpiRcrR0oXIh36e1jd96ZkkSxXFq7AOloIY4iqdqhMyan8lCEXpqnTSqBK8MCLV6w9ACDRZMCuB6FDiDjgbltSC0msypIiisag99R3F/uqSV9YUhwz1z46LkLMOn4dG+Wh/JTk+ewDI95frAwBfdjUVn9X24zM4oKiE8VmPvtEzdvpmoTThtZWwVbJyDWEo6n75D8Z9SHG1OzLSZ1pxr1SD4xWS+Sw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oSj45LYabSzsdjtMA04DXW06OY/9PMUlkSVOwUvmxr4=;
 b=rl9AC1t3USo/+K/NYZBGtCEFrHFYPE79i29CSuzeJ7/nJ8DzWtcZIybmlKNYHlVl8ectFyrM4RTHFGj1swl54vablv6MZ732Byi739OzzrxlCcfSHIhnga4rBi+mDFiNhL5xIC4LJPW3zwyEG/koWARwMVfZYDWdlAh4udXc5K5AGfXDD+rA6AsyUeiqr/yODTtvjSbHiZjnTj6lPYpzSaXd3oR2fBl+d3XmBipEmeA0J+c7JuoE7FZdCj8mOATJgvlxHJgWkS7siZlzVq+2uslE0Mj5DEuwVKS4apvcY/+ODAJ/NizsCH9pb2yd/v+gRPiRzESvjDWWOWPaO/12eQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oSj45LYabSzsdjtMA04DXW06OY/9PMUlkSVOwUvmxr4=;
 b=CdiSz9foDvzJ/+3Y6EFeRaDsMMu4eZywJGBRBvpKgbpPX3GcvOOzAVnVfahV7PjsoFa8XjsxWl/82wTJH9C8ridZ9AytuK9Wbs4J9wAV8AjkKoSsOT+Fw9ywuryawanIkxMeDRoOVDz8Tjsr5Zvio/PRSMEUK7ugn3NV2QjtrCY=
Received: from OS7PR01CA0061.jpnprd01.prod.outlook.com (2603:1096:604:253::19)
 by TYYPR01MB12506.jpnprd01.prod.outlook.com (2603:1096:405:19c::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 12:01:31 +0000
Received: from OS1PEPF0000D20F.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:253:cafe::4b) by OS7PR01CA0061.outlook.office365.com
 (2603:1096:604:253::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 12:01:31 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay005p.adwin.renesas.com; pr=E
Received: from ejcrelay005p.adwin.renesas.com (8.62.32.50) by
 OS1PEPF0000D20F.mail.protection.outlook.com (10.167.240.38) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Wed, 9 Dec 2026 12:01:31 +0000
Received: from demon-pc.adwin.renesas.com (unknown [10.226.93.6])
	by ejcrelay005p.adwin.renesas.com (Postfix) with ESMTP id 0284630000AF;
	Wed,  9 Dec 2026 21:01:28 +0900 (JST)
From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
To: William Breathitt Gray <wbg@kernel.org>,
	Biju Das <biju.das.jz@bp.renesas.com>
Cc: linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Subject: [PATCH v5 14/16] Documentation: ABI: move cascade_counts_enable to obsolete
Date: Wed,  9 Dec 2026 13:59:37 +0200
Message-ID: <20261209115939.3587933-15-cosmin-gabriel.tanislav.xa@renesas.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209115939.3587933-1-cosmin-gabriel.tanislav.xa@renesas.com>
References: <20261209115939.3587933-1-cosmin-gabriel.tanislav.xa@renesas.com>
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
X-MS-TrafficTypeDiagnostic: OS1PEPF0000D20F:EE_|TYYPR01MB12506:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 8886c0e9-7c01-489f-0e7d-08df55ec29c0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|376014|1800799024|36860700016|11063799006|261009223027099003|261021121427099003|261021123027099003|18002099003|22082099003|56012099006|261022105027099003|261026140227099003|261102123227099003|261026121527099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	oC9XDON5SeNr75uZUmvdaU4A3cDTTVEDyg/X99rj64F2cdzh6B+Pw4O0QE34kYKzI4KicR2vXQC8qk2RxBjDaEHBqmu4hDzhdecXRCbfqClsDSdvdWLZCKFLHC85Hlx75IjSksjuiEIQTKa87d1ZKThaefrxxMlRJO3wBPBrBxA23Y6oFZMgCS7/97of1Uvfrpqnechn85IvD+P6SnqMAHJ3cTxF7+0M2AOkU9gZ6NGHiScRqWWxYV2EV3aO44PftGE3TwAwQQZQ2ocdLc/ebk8BdqhtqKjtmDyv4e6C8wI1e1WVPj4bNvmNVGqgtiqh9duR0ZJXsfDgyN6Fw14lgxufqqvNE28HmYh2ll6UVZDKUJCCX9GgBqwR5OELgSMNG35tbJv9f3OnVQWYK0RLPw6c6iH6tvWPAxYFTz00MWQkwdFO5EnzbuAPQItkl/oJeDM9a8P+EXpdRt8cFJ9pbMt1uixVFRm++XTMHxb3y/WSM3m2IYgM6hrDxKAmBfOqk4F9ruESlKCF55knLGwjlg0gie44QooYRpTjd7IYXwL5rVDNA65+lEhuRXj/+O3rU9Y0ZOq7akrn8Xc+MtR/fwcnEe3gJILYRM8IIFf2vjK0T/PEFFR4d6MkHwb7GJ4MvhqcmwGwKQyvFi90xQ/rda2+9x5zjdL6ubfG9PjKiYmAkLtRQAEEtRV9aFqu6c7f9Hd5SW3w690yvlQOTK8J8w==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay005p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(376014)(1800799024)(36860700016)(11063799006)(261009223027099003)(261021121427099003)(261021123027099003)(18002099003)(22082099003)(56012099006)(261022105027099003)(261026140227099003)(261102123227099003)(261026121527099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	rHmaXjkIgl6mFUqOcVCmkFEW91Y16gW3r3aikI+M1CUPNM0S4kh0X3nhOcik/KTxMQW7XWYWwDOUaTwPsHjI2A275BNOAeZutaIbhQKyFNlW82arSt8QfmgZKg8iOwK/zywijtsB8vDGjMPjzlyXacNGnVKcONElhvQZ5XXKFjeTc811HCqfLYgrSged26gDVQykmtsGNsH7Ukth0U75Lc01wCQIcIM2TwkKy/hECRluPx4swVirR/cDy03CFe1DchNlg6V9gWti3khI1ndgFMEGx5ogXln9KF+ya8x0NVudstiQ5MWZxBh1FSKb7kwQ3BfCuBG2BxclLcjvGL7uu3V3iZxfljD/ULfald+XaPf/7tcQUxKIV6IyS0oVT96+mu/DjHcWDfEdxjqunOG5WQwQZAEsJlQDsVzIzvi+A5e9YeNvr4WufqHzq9pGmgcl
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 12:01:31.0359
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8886c0e9-7c01-489f-0e7d-08df55ec29c0
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay005p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: OS1PEPF0000D20F.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYYPR01MB12506

Only the rz-mtu3-cnt driver provides cascade_counts_enable. The driver
now handles count cascading automatically, so writing the attribute
has no effect.

Move the entry to obsolete and document its current behavior. Keep the
attribute for backwards compatibility.

Signed-off-by: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
---

V5:
 * move cascade_counts_enable documentation to the obsolete ABI

V4:
 * new patch

 Documentation/ABI/obsolete/sysfs-bus-counter | 10 ++++++++++
 Documentation/ABI/testing/sysfs-bus-counter  |  8 --------
 MAINTAINERS                                  |  1 +
 3 files changed, 11 insertions(+), 8 deletions(-)
 create mode 100644 Documentation/ABI/obsolete/sysfs-bus-counter

diff --git a/Documentation/ABI/obsolete/sysfs-bus-counter b/Documentation/ABI/obsolete/sysfs-bus-counter
new file mode 100644
index 000000000000..7a7d1cc515f9
--- /dev/null
+++ b/Documentation/ABI/obsolete/sysfs-bus-counter
@@ -0,0 +1,10 @@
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
diff --git a/Documentation/ABI/testing/sysfs-bus-counter b/Documentation/ABI/testing/sysfs-bus-counter
index 3e7eddd8aff3..6781ccf8f4c0 100644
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
