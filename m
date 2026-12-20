Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.195.150.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797806277;
	b=dNoDhZgbRneZUv4MxqH3Kmmw5yJkRsINFsCT7k4OrHR1j3yJlnAWfuTanHlGv8q8TY4F
	 +RcJo00CLyNLiZqSm1np/bvHM7NUan2dfLZPfdX07cuMdiQgDoap13mSynLcmds35mPQY
	 OsmWYDtUkrF+Q2E+Zv4YpMqk/w/N4Ni+/zlwBFcOvUJ0CysO0/5sr+wExuIs0Wd1a1NaO
	 tszwBMajvHvIMI6+faWbA7CidtRLiki1xy4QS/VIbi9XHTF7TZjwNIew43eY9FEoOrE7c
	 VCnEEcD1sz1JXd6POQIG63xU9XiDhckeAoRfmHekWHPdunaZ62ZXzr9AzSfjsb5efOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797806277;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SZL1w+CPJWaOQdUTr8KOXiPNkPB8kWAo3Y8JL+wVKZY=;
	b=uc3si6UEvzQMqMcCkYmqCKpHP+Gkw926erQDW8vllWjxBDANh3irqVInLMqX6cnOJsr+
	 cWR/mF8V5zkM3TsMltnKQPSBHUfnVUhvC5uPMkKR1TOkTYxInYtBe+0yEw9VWSzRstC2I
	 letodzE4cwosjj3v/5bXUFrD6XWhzbXobkfXD4apYQSLXbeSoPJtZZTibYvMISrrfHcVk
	 Iytjn1994JUZTWFu+wsZqPvzR5OIy7ebLoimqFaImmEAxILP+n+VZvrBxgqcSjdWx8efM
	 UplDqgNAn9pEDrKNxbo6V+wtxEkd7EAFCfI40yMdA1Sj7shb8s/oslfaNDmSUuunilg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tuxtab.com;
	spf=pass smtp.mailfrom=tuxtab.com;
	dkim=pass header.d=tuxtab.com header.i=@tuxtab.com header.a=rsa-sha256 header.s=2016050301 header.b=ekolZT6R;
	arc=none smtp.remote-ip=51.195.150.36
Received: from mx.pscan.uk (mx.pscan.uk [51.195.150.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3870606A31A;
	Sun, 20 Dec 2026 22:37:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3870606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=tuxtab.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxtab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=tuxtab.com header.i=@tuxtab.com header.a=rsa-sha256 header.s=2016050301 header.b=ekolZT6R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=tuxtab.com;
	s=2016050301; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To
	:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
	List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=SZL1w+CPJWaOQdUTr8KOXiPNkPB8kWAo3Y8JL+wVKZY=; b=ekolZT6RVsMvXxA/VQWKyoSk7R
	KaMgT0a+0BGiXq+ciUJppR7XeDeub5yiRzGDqvEN+rDFcVkM3LsciVrSprYPS2wFhhuVtATM1/Ofm
	hrx6XSme7gLXTWYNalbznINYMnwfASm4K5axP0cHCDcMgLUaQ1zkHaDmZWhHbjDnFxa8=;
Received: from [2a00:23c8:5aa4:901::1f6] (helo=desktop.lan)
	by mx.pscan.uk with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3 (FreeBSD))
	(envelope-from <dieselnutjob@tuxtab.com>)
	id 1xfPXD-000000008ed-3Dgi;
	Sun, 20 Dec 2026 22:37:43 +0000
From: Philip <dieselnutjob@tuxtab.com>
To: Andy Shevchenko <andy@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	David Airlie <airlied@gmail.com>,
	David Lechner <dlechner@baylibre.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Jagan Teki <jagan@edgeble.ai>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Jonathan Cameron <jic23@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Rob Herring <robh@kernel.org>,
	Simona Vetter <simona@ffwll.ch>,
	Thomas Zimmermann <tzimmermann@suse.de>
Cc: devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-rockchip@lists.infradead.org
Subject: [PATCH RESEND 3/7] drm/panel: jadard-jd9365da-h3: Allow sending the init sequence from enable()
Date: Sun, 20 Dec 2026 22:37:16 +0000
Message-Id: <20261220223720.483103-4-dieselnutjob@tuxtab.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261220223720.483103-1-dieselnutjob@tuxtab.com>
References: <20261220223720.483103-1-dieselnutjob@tuxtab.com>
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

Some panels ignore DCS commands sent while the DSI host is still in
command mode with the clock lane in LP-11, as it is during prepare().
Add an init_in_enable flag so such panels get their init sequence from
enable(), once the host has started sending video.

Written with the help of an AI assistant (Claude); reviewed and tested
on the hardware by the submitter.

Signed-off-by: Philip <dieselnutjob@tuxtab.com>
---
 .../gpu/drm/panel/panel-jadard-jd9365da-h3.c  | 23 +++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-jadard-jd9365da-h3.c b/drivers/gpu/drm/panel/panel-jadard-jd9365da-h3.c
index 5202c1ffc..825d1f590 100644
--- a/drivers/gpu/drm/panel/panel-jadard-jd9365da-h3.c
+++ b/drivers/gpu/drm/panel/panel-jadard-jd9365da-h3.c
@@ -32,6 +32,11 @@ struct jadard_panel_desc {
 	enum mipi_dsi_pixel_format format;
 	int (*init)(struct jadard *jadard);
 	bool lp11_before_reset;
+	/*
+	 * Some panels ignore commands sent before the host has started
+	 * sending video: send the init sequence from enable() instead.
+	 */
+	bool init_in_enable;
 	bool reset_before_power_off_vcioo;
 	unsigned int vcioo_to_lp11_delay_ms;
 	unsigned int lp11_to_reset_delay_ms;
@@ -127,11 +132,20 @@ static int jadard_prepare(struct drm_panel *panel)
 	gpiod_set_value_cansleep(jadard->reset, 0);
 	msleep(130);
 
-	ret = jadard->desc->init(jadard);
-	if (ret)
-		return ret;
+	if (jadard->desc->init_in_enable)
+		return 0;
 
-	return 0;
+	return jadard->desc->init(jadard);
+}
+
+static int jadard_enable(struct drm_panel *panel)
+{
+	struct jadard *jadard = panel_to_jadard(panel);
+
+	if (!jadard->desc->init_in_enable)
+		return 0;
+
+	return jadard->desc->init(jadard);
 }
 
 static int jadard_unprepare(struct drm_panel *panel)
@@ -175,6 +189,7 @@ static const struct drm_panel_funcs jadard_funcs = {
 	.disable = jadard_disable,
 	.unprepare = jadard_unprepare,
 	.prepare = jadard_prepare,
+	.enable = jadard_enable,
 	.get_modes = jadard_get_modes,
 	.get_orientation = jadard_panel_get_orientation,
 };
-- 
2.25.1

