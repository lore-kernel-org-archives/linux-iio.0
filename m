Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797619597;
	b=xEwImFWvljPr30qDAON5Uq3G+BfgTVl5pIm9iE89mTFln4EQvISlYsrcx5RbWbvrjK35
	 dMZoliyX5zWk2L33kZBCDuNqjQrwOuh1c8n3ZNIjV0dC+1fNteamcAiPQ16EzW2mvcQ7j
	 HONw/gjlz9KtIPpC0tydEF+8YcR26bU0n6pS8UfBdtSVfDgvuX3pGSjV+Y7myfk/7cX66
	 R7xOk3y0DNurIWCGaXlO1RGplHHa2V3yxD+q+xkaHdJFpZAUvRTXgIUByDMotajZ1M20O
	 nlvvyjHlmWLrtmxvJfAv2yyMP4y1gFq5rMTSnwtJ+P4BZvGZF7f2jLPCORkzhZ7QYWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619597;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:
	 X-Source-IP:X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=way5kKqL7mnvhEDYeVC0bR0V9GpGtqDFASj/P3xkAAY=;
	b=SGl3pt4nIh6HXq5CWN8TguOciZmbGFxQt6fvvWiT49lUW16gtLt/ifTZFIqpHDXfNv4U
	 WLQhg1LJkOaBQ1I31+chj0a09lIepGnGLHHBtZ6aBYFYUyjBnPeu3BA28Vg2pWD7eb8M0
	 PCMeDMu51e+r/MmQ8wAvwgvj10dbdJ7OtjJii36YM26SfukSsktGVcoWwIQEH7HUW1mWs
	 v8zoLM8y1yDdUg5TWcs3gtm6FZOpVf0at2yVvwGw7V2Xs9ILRyG1+BnkZ/eAnw5nTf0ZM
	 E/DHwKSYhkNJMxDB3xOpu08YavehsoXzA3bIwYV1OojIGw9r3ufQDsqBQe/XLzrzwsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=Acbo5hw+;
	arc=none smtp.remote-ip=35.89.44.37
Received: from omta38.uswest2.a.cloudfilter.net (omta38.uswest2.a.cloudfilter.net [35.89.44.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81818606A336
	for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 18:46:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81818606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=Acbo5hw+
Received: from eig-obgw-6001b.ext.cloudfilter.net ([10.0.30.143])
	by cmsmtp with ESMTPS
	id ecTgxA6KZVK9UecyTxU35s; Fri, 18 Dec 2026 18:46:37 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id ecySxvTyqqJ31ecySxC9Na; Fri, 18 Dec 2026 18:46:36 +0000
X-Authority-Analysis: v=2.4 cv=X5VSKHTe c=1 sm=1 tr=0 ts=6b257f8d
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=_jlGtV7tAAAA:8 a=wHdoTijUt9t7wvcR8TcA:9
 a=nlm17XC03S6CtCLSeiRr:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=way5kKqL7mnvhEDYeVC0bR0V9GpGtqDFASj/P3xkAAY=; b=Acbo5hw+FA42
	w1yLHtGkaozxbrzW+jISZAYeitQ6ece1ou1+4i2pzokpHAkvieSJjUNO0EfAHMoz4XUippnyTTJug
	wj+YgzW9sq8LcZtkCQx18+H+m3AX8Lqy7yBbHsBOz62GA58D9lhnJUhDhhzF254pekW3IL8hK6HOR
	kP2QPE38j0qo2QVpBTaBouLB0xAVjVM7ykasafTSY+i6K1Zq26jSf+XPp7r6UjoJbQi7JSY6DPAJ3
	i4Gp1In66HkZm//THRZpXHpVP1EYwevdBZbcJrMleLxgLw6HoQiAHqpqDqw2RZ4ODuyCwtFdvmoV/
	CMmcX7HJySLFC89X2Q3CpQ==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:56546 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xecyR-00000001aI6-2xwB;
	Sat, 19 Dec 2026 00:16:35 +0530
From: Guenter Roeck <linux@roeck-us.net>
To: linux-hwmon@vger.kernel.org
Cc: Jonathan Cameron <jic23@kernel.org>,
	Andreas Kemnade <andreas@kemnade.info>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Guenter Roeck <linux@roeck-us.net>
Subject: [RFC/RFT PATCH 1/3] hwmon: (core) Add hwmon_has_chip_config() and decouple HWMON_C_PEC from OF/read
Date: Fri, 18 Dec 2026 10:46:28 -0800
Message-ID: <20261218184630.3957362-2-linux@roeck-us.net>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261218184630.3957362-1-linux@roeck-us.net>
References: <20261218184630.3957362-1-linux@roeck-us.net>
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
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xecyR-00000001aI6-2xwB
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:56546
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 31
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfDCd+/v1swf28WqamO63ZWc3WJRZ/Nb/QUb3DjS3qjeiBPC8drD9PmD4fSMNtdD488TgmDCRmAY/e7d9eMAde6zqCcoYv2BJ5TOJTWP84SmtDHQgd9T8
 bwSao7hiX311g9fBYuB75MH9XxPVdYFLi/VAVJ7KEm2xQQuN5SJz+myLOSCbGYFxK3NPn2v5M4JKsGLJw23jU/8WQO/lnPqF/mrA9R5LFdvESzp+5l/msaDY

Introduce hwmon_has_chip_config() to check for a flag across all
hwmon_chip entries in struct hwmon_chip_info rather than assuming the
flag is always present in chip->info[0]->config[0]. Use it for both
HWMON_C_REGISTER_TZ and HWMON_C_PEC, and start scanning from index 0
in hwmon_thermal_register_sensors() so hwmon_chip need not be first.

Also drop the hdev->of_node and chip->ops->read checks for HWMON_C_PEC,
since SMBus PEC support does not depend on devicetree or on a driver
read callback.

Fixes: 4ce6e8a859f0 ("hwmon: Add PEC attribute support to hardware monitoring core")
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
---
 drivers/hwmon/hwmon.c | 28 +++++++++++++++++++++-------
 1 file changed, 21 insertions(+), 7 deletions(-)

diff --git a/drivers/hwmon/hwmon.c b/drivers/hwmon/hwmon.c
index 8ada16c61c46..7131b96b4b7c 100644
--- a/drivers/hwmon/hwmon.c
+++ b/drivers/hwmon/hwmon.c
@@ -276,7 +276,7 @@ static int hwmon_thermal_register_sensors(struct device *dev)
 	if (!IS_ENABLED(CONFIG_THERMAL_OF))
 		return 0;
 
-	for (i = 1; info[i]; i++) {
+	for (i = 0; info[i]; i++) {
 		int j;
 
 		if (info[i]->type != hwmon_temp)
@@ -315,6 +315,22 @@ static void hwmon_thermal_notify(struct device *dev, int index)
 	}
 }
 
+static bool hwmon_has_chip_config(const struct hwmon_chip_info *chip, u32 flag)
+{
+	int i, j;
+
+	for (i = 0; chip->info[i]; i++) {
+		if (chip->info[i]->type != hwmon_chip)
+			continue;
+		for (j = 0; chip->info[i]->config[j]; j++) {
+			if (chip->info[i]->config[j] & flag)
+				return true;
+		}
+	}
+
+	return false;
+}
+
 static int hwmon_attr_base(enum hwmon_sensor_types type)
 {
 	if (type == hwmon_in || type == hwmon_intrusion)
@@ -1011,11 +1027,9 @@ __hwmon_device_register(struct device *dev, const char *name, void *drvdata,
 
 	INIT_LIST_HEAD(&hwdev->tzdata);
 
-	if (hdev->of_node && chip && chip->ops->read &&
-	    chip->info[0]->type == hwmon_chip) {
-		u32 config = chip->info[0]->config[0];
-
-		if (config & HWMON_C_REGISTER_TZ) {
+	if (chip) {
+		if (hdev->of_node && chip->ops->read &&
+		    hwmon_has_chip_config(chip, HWMON_C_REGISTER_TZ)) {
 			err = hwmon_thermal_register_sensors(hdev);
 			if (err) {
 				device_unregister(hdev);
@@ -1026,7 +1040,7 @@ __hwmon_device_register(struct device *dev, const char *name, void *drvdata,
 				goto ida_remove;
 			}
 		}
-		if (config & HWMON_C_PEC) {
+		if (hwmon_has_chip_config(chip, HWMON_C_PEC)) {
 			err = hwmon_pec_register(hdev);
 			if (err) {
 				device_unregister(hdev);
-- 
2.45.2

