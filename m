Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.63
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796817683;
	b=32zP21XsSianGH4iGsxbgKR9QVy47tzG52fgBD87zgHu5Ein/0OqzOcpt6w0BsIdiFXo
	 733olUPhDwgMt0ITPtfyJMQwGYH8lmrOwLCDH2CAC25AY8PlcFaXGAmGgVKiBuo2uCm5Z
	 t/QmK1G3fRSxBzxMZY9KESy4nGG/FVF2T6dKfuveIhC/y7zRRUE7JTFTtbtQU5YH9Eumf
	 LIvo/V8vziVGNEcLR86S5FPF7/fEV4jheqhJ/VBMf0MwIPtdylF29bdJgLdvPoWr+/Ixw
	 72P9rVuDKDy0kWka25ximMoqlO7XYSkPhNsSP86M0uK+ivbr+2M/O4/96bk1l46W4qw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817683;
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
	bh=CdVizir+7NxLAyklr/pJO8GedcgqgOpO0rQ4AKHhip4=;
	b=O+/5sGonrcKw6qbUhk2NRQ9smLrwgT6ydQ2R9LfPz6H6vhc+Wrbad69NFQe1YHQh2oqn
	 OYiFRVfsYbkS86tlpSeDFv1M5hP6Ge4coc2Bm3cAx0KoIHb2hkuyIDR/+wLG/H7duPoL0
	 /t3ikUf8EEFB14UV2gZwfpfXTUbfPhCZS7nKgw3skNgfeJzXItuwWBdvT3ZE3OL/wAuYZ
	 Agd90GV/1Fc+m70ZTRvUnBeJMMdfa8yxXbgR41E2qJmG2EjqDJGhdbdLSXT55cizSzsFz
	 5yvybPuMsTHesaP9HSvbc87PyoGtKWj1/upzoXr2Sid5BHqqFsjdmlhV/zQg0JPAxCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b="Wy/KfK3N";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.63
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010063.outbound.protection.outlook.com [52.101.229.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8EB9606A334;
	Wed,  9 Dec 2026 12:01:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8EB9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=Wy/KfK3N
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zS9Ah4OpTjXoNQd7GHiYAPhEQ95v2g3fE25lfqv3MXsJUl17S3yhkr/gq4PaBDw85iGb+XgfQ8iC9Kpd3cyPT+L7e0bmNPjhyPwNyIHWYYKuMAGhOpBGQOf1dASFuRJbksF8HnSxBlnCargtJuq3MapdFiLBpUs2SR2UzbSUBLQ99gPsQPiXdUqGG4iRxTwYOAj8+rmu/lvuLTe/BpV4WhyKyBKyfx80JJRtOL/W7o0xXNGVNoVaRLfFTvBj1aW14YfTWLtkRGVEVoIZJkEVQPokvw5q4n9tDJwgxwFwuPRnMwv8EWu/QPkFvj06o4uT7wYIQGSepqceIK8QdRJzbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CdVizir+7NxLAyklr/pJO8GedcgqgOpO0rQ4AKHhip4=;
 b=NaCBTWAuagvBy7m/XD7bXooOOofHBMjgHmgGMIwsrCzUshv+++icqiVz9seSVii9b39YedaXInoIlgI2gNjkjQmRhULPeLVFqYSUhQVzBn9+KHrgV5iN6RWETmttXHQHde+LW1I+lL857wo2CJRSnRaRq9LVPuJez8kT/sAP25xnUAiDrEzdHv8XpmNH2mojJ6rbG3goB/B08LEY1EqrsIG7SrvOD/IzFTJy+7FBYPF66nK7GyHoNYS5zbygb84VnR5rx7uVTF3xIQXiLluICFY2S8DOP3RcqXIhAc4oQsm3ZRLf8G6muLSM6pCXIkcPUx9jWATcFchaLxeV6+dKfA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CdVizir+7NxLAyklr/pJO8GedcgqgOpO0rQ4AKHhip4=;
 b=Wy/KfK3NIEKzgv4tv3sU4822DWlNM5V/Ys6LDZsd9Y3avwZl5mlztLpx8P2xmDtLNpXsAMjR01lFPd8YpMNd2VUeNFzVKgM4QPfKCMMcYJGoiaToLxdoXi/8fFGtNBn58w6b8S2qL5XlGCs3wddaip9AZ8QPwANffPvfJoA3eXs=
Received: from TYZPR06CA0009.apcprd06.prod.outlook.com (2603:1096:405:19d::12)
 by TYCPR01MB8738.jpnprd01.prod.outlook.com (2603:1096:400:188::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 12:01:18 +0000
Received: from TYO1EPF00005022.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:19d:cafe::f) by TYZPR06CA0009.outlook.office365.com
 (2603:1096:405:19d::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 12:01:18 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay005p.adwin.renesas.com; pr=E
Received: from ejcrelay005p.adwin.renesas.com (8.62.32.50) by
 TYO1EPF00005022.mail.protection.outlook.com (10.167.240.7) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Wed, 9 Dec 2026 12:01:18 +0000
Received: from demon-pc.adwin.renesas.com (unknown [10.226.93.6])
	by ejcrelay005p.adwin.renesas.com (Postfix) with ESMTP id CD5D23000247;
	Wed,  9 Dec 2026 21:01:16 +0900 (JST)
From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
To: William Breathitt Gray <wbg@kernel.org>,
	Biju Das <biju.das.jz@bp.renesas.com>
Cc: linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Subject: [PATCH v5 10/16] counter: rz-mtu3-cnt: cache function values
Date: Wed,  9 Dec 2026 13:59:33 +0200
Message-ID: <20261209115939.3587933-11-cosmin-gabriel.tanislav.xa@renesas.com>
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
X-MS-TrafficTypeDiagnostic: TYO1EPF00005022:EE_|TYCPR01MB8738:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 6b2543eb-06ce-4feb-2162-08df55ec227f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|36860700016|1800799024|376014|56012099006|11063799006|6133799003|22082099003|18002099003|18092099006|261028144727099003|10067099003|261026121527099003|261022105027099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	vK3P3i7ZxLSI2cICoczEfcJHscWX0hZu7eWzPQRpLY3+MFKlyQ/0MMzm5OB63fvEyR14/faub2FjrRv2Ccj4sfkcZNEmrHXAOwoygMrkLYgX9Q0dMA9tlZ6AGa7sQ6JRCy6TWHTXOcxXBI0aMqTN7m4K6ugPCy8YDLMqWHW56PxVSOSbp/fKyxwMK1pfSZtOwRkyvSbZQXpgGBioA44E1+IKhW3ulLjs2Fj3cA9gOMyzPOO9SeXrxJ6ysbe4d3YTefKREvm90tQZhBb5iDC1XzNGhPrFsK4U0cJLrW1lkVBJo3/t2rmZ/oV0aAqbKuHGQLZK07EZaXOWvuIgtT5ms7udZvIiMXRjRaeS3pm913+mpMUWBeQJxposqE6E9nJSlzqWTIubRvwlG0HI/4c26dD/949siJQ9leR2R3jIBzi4hGfzts/zWGPq6fLGCBqc83ZiKveUGvN2/HgD5Ddk5/CSfFeKr22hPivlA7vXshyM8CyNdFtFOOBwDLKo2pJCjBXck1M3co4L51ync0t2KgBq8IFaWL36l7g4/ZNHb/pBFH9tWJl2uv3jiHHEwxGzbbukagTkaqWhSqqKrx9rUNLK6drP0hCQzn9T1BoHFd+sxR1ZvOvLpA8jxjun5Dwrms6sxieMpSP35qIkpRD/Xja7iazrqyp7IEIyWHd6VAco44AqpPbUF7MVGKD0fud5UQZ4rNRJy/zV2ZCixAao2w==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay005p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(36860700016)(1800799024)(376014)(56012099006)(11063799006)(6133799003)(22082099003)(18002099003)(18092099006)(261028144727099003)(10067099003)(261026121527099003)(261022105027099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	8sx238BFyx0aThUEkQ/VTc9O5Pa64y9dTC/pBdNp/zC+sevrBrGerDtN6OTmq5HIE3pkVZQAgfGDCCh8fvpA/zxLrQon1wjDH3khLhvFfFB1BkMqq8/hUYIPimk5QK7i0sPlX0vDPdqSUxyxLtGIpUyY7rDK6uH45265tUFZnffV7tUi9VideCSSYuoIezebi/NxyHC4tJP/AXYQT4RBPHi7jZOCFm+naGUihObf5J5y+2CWLoivmamuuQCtgLsQgDBfOdDxVudYfpvvwrmQ8flDo/ezTO87I8gEZvejOOpuimtcFHPEae4JRygoJbr405tnGJrU7D9DLcvnRW1BPlYkAmBxEnRG/7NxzrTgU4NYkeLValMrmKkw7/ufwLUYOK0i6lbYRjsJyO5ovAQtJexHw5B5Cak6ZF6xxSFFjAUw5dyMguUNKRY2N7/ZVQj+
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 12:01:18.8789
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6b2543eb-06ce-4feb-2162-08df55ec227f
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay005p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: TYO1EPF00005022.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB8738

If an MTU3 channel is used in a specific phase counting mode, when
disabling it and enabling it again, the user set mode is lost because
the timer mode register (TMDR1) is initialized to the default value.

Save the timer mode after setting it and restore it on enable.
Use the cached value to determine the function in
rz_mtu3_count_function_read_helper().

Avoid writing the TMDR1 register when the count is disabled to prevent
writing registers without actually owning the channel, as the busy check
inside ch->is_busy can race with PWM operations.

Since runtime PM is ensured to be resumed if the count is enabled, drop
the pm_runtime_get_sync() and pm_runtime_put() calls.

Signed-off-by: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
---

V5:
 * no changes

V4:
 * no changes

V3:
 * no changes

V2:
 * add struct rz_mtu3_cnt::timer_mode documentation

 drivers/counter/rz-mtu3-cnt.c | 35 ++++++++++++++++-------------------
 1 file changed, 16 insertions(+), 19 deletions(-)

diff --git a/drivers/counter/rz-mtu3-cnt.c b/drivers/counter/rz-mtu3-cnt.c
index 167213472e0b..f5e5bef27445 100644
--- a/drivers/counter/rz-mtu3-cnt.c
+++ b/drivers/counter/rz-mtu3-cnt.c
@@ -68,12 +68,14 @@
  * @count_is_enabled: Enabled state of Counter value channel
  * @ceiling: Cache for ceiling values
  * @count: Cache for count values
+ * @timer_mode: Cache for timer mode values
  */
 struct rz_mtu3_cnt {
 	struct mutex lock;
 	struct rz_mtu3_channel *ch;
 	u32 ceiling[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
 	u32 count[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
+	u8 timer_mode[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
 	bool count_is_enabled[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
 };
 
@@ -218,17 +220,11 @@ static int rz_mtu3_count_write(struct counter_device *counter,
 	return 0;
 }
 
-static int rz_mtu3_count_function_read_helper(struct rz_mtu3_channel *const ch,
-					      struct counter_device *const counter,
+static int rz_mtu3_count_function_read_helper(struct rz_mtu3_cnt *const priv,
+					      int id,
 					      enum counter_function *function)
 {
-	u8 timer_mode;
-
-	pm_runtime_get_sync(counter->parent);
-	timer_mode = rz_mtu3_8bit_ch_read(ch, RZ_MTU3_TMDR1);
-	pm_runtime_put(counter->parent);
-
-	switch (timer_mode & RZ_MTU3_TMDR1_PH_CNT_MODE_MASK) {
+	switch (priv->timer_mode[id]) {
 	case RZ_MTU3_TMDR1_PH_CNT_MODE_1:
 		*function = COUNTER_FUNCTION_QUADRATURE_X4;
 		return 0;
@@ -260,7 +256,7 @@ static int rz_mtu3_count_function_read(struct counter_device *counter,
 	if (ret)
 		return ret;
 
-	ret = rz_mtu3_count_function_read_helper(ch, counter, function);
+	ret = rz_mtu3_count_function_read_helper(priv, count->id, function);
 	mutex_unlock(&priv->lock);
 
 	return ret;
@@ -299,9 +295,9 @@ static int rz_mtu3_count_function_write(struct counter_device *counter,
 		return -EINVAL;
 	}
 
-	pm_runtime_get_sync(counter->parent);
-	rz_mtu3_8bit_ch_write(ch, RZ_MTU3_TMDR1, timer_mode);
-	pm_runtime_put(counter->parent);
+	if (priv->count_is_enabled[count->id])
+		rz_mtu3_8bit_ch_write(ch, RZ_MTU3_TMDR1, timer_mode);
+	priv->timer_mode[count->id] = timer_mode;
 	mutex_unlock(&priv->lock);
 
 	return 0;
@@ -394,8 +390,8 @@ static void rz_mtu3_32bit_cnt_setting(struct counter_device *counter)
 	struct rz_mtu3_channel *const ch2 = rz_mtu3_get_ch(counter, 1);
 	struct rz_mtu3_cnt *const priv = counter_priv(counter);
 
-	/* Phase counting mode 1 is used as default in initialization. */
-	rz_mtu3_8bit_ch_write(ch1, RZ_MTU3_TMDR1, RZ_MTU3_TMDR1_PH_CNT_MODE_1);
+	rz_mtu3_8bit_ch_write(ch1, RZ_MTU3_TMDR1,
+			      priv->timer_mode[RZ_MTU3_32_BIT_CH]);
 
 	rz_mtu3_set_ceiling(ch1, RZ_MTU3_32_BIT_CH,
 			    priv->ceiling[RZ_MTU3_32_BIT_CH]);
@@ -413,9 +409,7 @@ static void rz_mtu3_16bit_cnt_setting(struct counter_device *counter, int id)
 	struct rz_mtu3_channel *const ch = rz_mtu3_get_ch(counter, id);
 	struct rz_mtu3_cnt *const priv = counter_priv(counter);
 
-	/* Phase counting mode 1 is used as default in initialization. */
-	rz_mtu3_8bit_ch_write(ch, RZ_MTU3_TMDR1, RZ_MTU3_TMDR1_PH_CNT_MODE_1);
-
+	rz_mtu3_8bit_ch_write(ch, RZ_MTU3_TMDR1, priv->timer_mode[id]);
 	rz_mtu3_set_ceiling(ch, id, priv->ceiling[id]);
 	rz_mtu3_set_count(ch, id, priv->count[id]);
 
@@ -644,7 +638,7 @@ static int rz_mtu3_action_read(struct counter_device *counter,
 	if (ret)
 		return ret;
 
-	ret = rz_mtu3_count_function_read_helper(ch, counter, &function);
+	ret = rz_mtu3_count_function_read_helper(priv, count->id, &function);
 	if (ret) {
 		mutex_unlock(&priv->lock);
 		return ret;
@@ -831,6 +825,7 @@ static int rz_mtu3_cnt_probe(struct platform_device *pdev)
 	struct device *dev = &pdev->dev;
 	struct counter_device *counter;
 	struct rz_mtu3_cnt *priv;
+	unsigned int i;
 	int ret;
 
 	counter = devm_counter_alloc(dev, sizeof(*priv));
@@ -846,6 +841,8 @@ static int rz_mtu3_cnt_probe(struct platform_device *pdev)
 	priv->ceiling[RZ_MTU3_16_BIT_MTU2_CH] = U16_MAX;
 	priv->ceiling[RZ_MTU3_32_BIT_CH] = U32_MAX;
 	priv->ch = &ddata->channels[RZ_MTU3_CHAN_1];
+	for (i = 0; i < RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS; i++)
+		priv->timer_mode[i] = RZ_MTU3_TMDR1_PH_CNT_MODE_1;
 
 	mutex_init(&priv->lock);
 
-- 
2.56.1
