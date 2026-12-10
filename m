Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943671;
	b=nUOvtZ1fc0DpFqrb+NdBmPupTWmSQzmll8kA8KRl2jjVyqYyq1In2Dsys14dDMUnT3WL
	 2fUX0gRKfsBJJVstMrt57Zt2IkCNXunQEp6m29syLR3E+FuOx1jaaxm5I6hIRHXcDu4g1
	 FWMR/2Y8s+rkw246p5nNY9GSHQSEgP4/D+vR0IJEPQZz4bThYxIShI59lBI0T3htiKS6X
	 EBeuYioa6x6CNCkza15Xl5vQgnYcL1bQRHGHlgyDOv4SJ47AMQChuyn4kJDQuO9GqzyRs
	 mvmmD3k7bO2EIEM8k7RcZIQCfyXjCPIqR8MUyQ+UQfmq+/Pa/DUdua+t4orNyKmD9kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943671;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=kCE2XOc5U5Ev+97f8tPVNWn/8WecWYqsmRZghYkAjAM=;
	b=coZgW17S0yN24AJ1iVqpv5fTCn9Ov4msD+kbMrq5KW10R/Hy3KrxpXu4gZ77jReLO4R2
	 bJaMeLGslVphkD5ZXL5LpcAworP7O72YHnTjzpR6lTDdgheuaf50G61gBHU2/CUlQaBnc
	 AEn5TFQK46v5p1A/FlcL42gnNbjgEI8bF23AwlNQzW6Nspb36U44KpTYM5cmwg8Uy3/Yo
	 O5qIfx+jSXiUdlBdQR/0fUXH95d3h3rSZfX8HDWAR0JKqmT7Fv5RvNDt2yULWvFVzikiU
	 WbA5M45JN44X+dlb4a1mqboWhtMMSxiNkdo/7PGyVNMlGc97HZzFqsUqMLfytcwgjjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=em4b5L+H;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A43A606A31D
	for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 23:01:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A43A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=em4b5L+H
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-71b45386310so235354eaf.3
        for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 15:01:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796943670; x=1797548470; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kCE2XOc5U5Ev+97f8tPVNWn/8WecWYqsmRZghYkAjAM=;
        b=em4b5L+H4SsfU1coKzPI8cpGUVau2Y5dqTjbxh9MYtlcvwGnQJlL/pVDZADgIoJPyW
         rmrBHNpycAN/sgpaELVcCH8Je1Jkfu39GwlN9AoNJEIWfHyUEbLrOOFiwjCUubaMxAUM
         S/1Z9ZR2qlJQ/i9sjeDVsv9RGK4IYuuABJQy7moDW6Saky8wcgeqD+ayN0LYCCaTchja
         rCTy5j4t1ae4wIWGsY8Wta3xvUdvPlchcHEq5jkdZoBzJ6OkWaaXJ11dYSKOKg7X1cvs
         e626ZNrn4gWDnG+Y/ZueWkPlfSrxTEwzleKXlAEDaRX0G9h2OBtxFGm4D9VwmlrkCg+u
         4yPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796943670; x=1797548470;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=kCE2XOc5U5Ev+97f8tPVNWn/8WecWYqsmRZghYkAjAM=;
        b=RJSSA6FYgYdKMqXaicH640IAGdmV7aNGGtqHc7S6EQ3kzLksnSkG1sp7jE3noJoyiS
         P/S2MWARPm+Fy3/duFgpL50fAcLMY8WOAyvCSULwpkfOdGixzGE5ik3Zb8yHExsFJNow
         xlio3f+2d4jDLUVfn8AUnCuhVRjfETqvRQffhRXZ2jgCdJBR43c53DFyQpIblQASmP0W
         yVP+LA+KIOtyRnN6QMp+gQZhWgpnUtwClhW7P8vrCe7sz05Qkg+xiWB2bj4DotO2MYVH
         9MMD/F6MNZWqOoD2+9noENa+QoLNpLpkN/hUCDhC9pjkiHpM46thP2U83kcN0ZhzhODq
         SOtw==
X-Gm-Message-State: APuU4Z8bKD7BoG2UwwTxtvojLonScIcOtFwPcNTlDIwJBBfglk+TjmP2
	WKQlycJDoYM7KJBYRueWZioKXq2Zw4jHlApYLfu1Idu7uEjnejsgYkdBYoF5ViPv/zQ=
X-Gm-Gg: AZFdTZe1iIA8XrN/yEpC012P2kUYuQvs7hquQP8k44ihjAHiNQbbGS1sQ1W4srtq79c
	vuS832mrqRYXbNkQf2CwZi5zyiUImye2Dmrpw98ugDQJLREihUynX+D1A1iCEcNQ3RsKG1VmyyQ
	iMMirCiMcL5uwkSMwtYRYZXVB3tH02nswA9/RIiZXFszosX3/LHBwXfxIeqs0ouAHWU3re6LGFj
	M5hvyXLUEa22h4ERiBCJammR27YfEUDI5TajxPHr2NKw74K8h9DyvabYz5xqp40DaImUhXltshz
	jwqAXfrmJsQWRVlVblOK3aqu7xIniMjCcpNloeylUuomIi/leI+e1cFegSbU+LuxFfgRY2qLYfx
	koG93gYbWIrC8mkHQ8plGKCvp05YkXpBsF4WmfMxmHtnqIKOZ3xIguYgBk19go10Vyx652llOqK
	hb5eYAybgTUa6ZULoZZJzLsCXJ3P+P2rDlcyvqamyapXARpFfeeRKdtCW2QPFjw3dBzMQYeIKtU
	aSecuEVzsGB6VYUeFyyxAr/iwfMMMq++BEzqBH6nF6LuXgKBD77/7Zbp3z5vgL7xoC1IT8g1FuG
	Dw+CiRpCDKW1RM23qLkS84m7sFecsY093Q==
X-Received: by 2002:a05:6820:617:b0:71b:c1a8:c6eb with SMTP id 006d021491bc7-71c4cf8b62fmr493601eaf.69.1796943670161;
        Thu, 10 Dec 2026 15:01:10 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:4094:27eb:fcd5:65b7])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c4d63a1c8sm319512eaf.13.2026.12.10.15.01.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:01:08 -0800 (PST)
From: "David Lechner (TI)" <dlechner@baylibre.com>
Date: Thu, 10 Dec 2026 17:01:01 -0600
Subject: [PATCH] iio: adc: ti-ads1018: only set MUX for voltage channels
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-ti-ads1018-temp-mux-v1-1-54f6bbcef070@baylibre.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQqDMBBA4avIrDuQScG/q5QuYjLqCFrJRBHEu
 ze1y2/x3gnKUVihLU6IvIvKZ8mgRwF+dMvAKCEbrLElWTKYBF1QMlRj4nnFeTuQn6X3dWi6ygb
 I5Rq5l+O+vt5/69ZN7NNvBdf1BWC7M293AAAA
X-Change-ID: 20261210-ti-ads1018-temp-mux-e36cc8d9b72d
To: Kurt Borja <kuurtb@gmail.com>, Jonathan Cameron <jic23@kernel.org>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org, Chris Hall <c-hall@ti.com>, 
 Patrick Edwards <pedwards@ti.com>, 
 "David Lechner (TI)" <dlechner@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2689; i=dlechner@baylibre.com;
 h=from:subject:message-id; bh=8Pf85ivrWi7s8ZAtixstcBO3gtFBGXeFE/ohwvMpoOM=;
 b=owEBbQGS/pANAwAKAcLMIAH/AY/AAcsmYgBrGy8vM5ic+dkVyWvba34l0+GrlNmESO7AAbjs0
 HUHu+2Mz7eJATMEAAEKAB0WIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxsvLwAKCRDCzCAB/wGP
 wOo9CACBC3F9o5D9edEX1EsQctRnhIX5aVAjVovt9oz6b7N9gqjz6FFk20F4SkBYtRKRzsM9v3u
 HtjbYKk7t0lFzjan3eucTI90NYldDpIImO/bBU7DQO2srWGBn++el3TmkHhpU7+2EntwWnaO4Sl
 iLPW85jzs3h8UIpKLz9sJW0QXYYjVj8i2yTDfonbGGSPcrn7Vse2kGWcxD4ObMmgzC+ud4+83A0
 HFNB+uxZfU/tNEp0XImmyh58PbnyK8hYcgvlnLTNwhaTXDmDaRI1c+j9HrDi8i5jWqIO+DRor6M
 Vh7KJ0bGI6aBUmHIqMyoypdxU7uzvSWQq3c1tu3e93yjUO2R
X-Developer-Key: i=dlechner@baylibre.com; a=openpgp;
 fpr=8A73D82A6A1F509907F373881F8AF88C82F77C03

Leave the MUX field at 0 when reading the temperature sensor.

The MUX field was set from the scan index, which is 8 for the temperature
channel and does not fit in the 3-bit field. FIELD_PREP() masked it to 0,
so the chip got a valid value, but only by accident. TS_MODE selects the
temperature sensor instead of the input mux, so set one or the other in a
helper shared by single-shot and buffered reads.

Signed-off-by: David Lechner (TI) <dlechner@baylibre.com>
---
 drivers/iio/adc/ti-ads1018.c | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/drivers/iio/adc/ti-ads1018.c b/drivers/iio/adc/ti-ads1018.c
index 8f2d03eee77b6..ab77b9b9149c2 100644
--- a/drivers/iio/adc/ti-ads1018.c
+++ b/drivers/iio/adc/ti-ads1018.c
@@ -231,6 +231,14 @@ static int ads1018_spi_read_exclusive(struct ads1018 *ads1018, __be16 *cnv,
 	return 0;
 }
 
+static u16 ads1018_cfg_input(struct iio_chan_spec const *chan)
+{
+	if (chan->type == IIO_TEMP)
+		return ADS1018_CFG_TS_MODE_EN;
+
+	return FIELD_PREP(ADS1018_CFG_MUX_MASK, chan->scan_index);
+}
+
 /**
  * ads1018_single_shot - Performs a one-shot reading sequence
  * @ads1018: Device data
@@ -269,14 +277,11 @@ static int ads1018_single_shot(struct ads1018 *ads1018,
 	int ret;
 
 	cfg = ADS1018_CFG_VALID | ADS1018_CFG_OS_TRIG;
-	cfg |= FIELD_PREP(ADS1018_CFG_MUX_MASK, chan->scan_index);
+	cfg |= ads1018_cfg_input(chan);
 	cfg |= FIELD_PREP(ADS1018_CFG_PGA_MASK, pga_mode);
 	cfg |= FIELD_PREP(ADS1018_CFG_MODE_MASK, ADS1018_MODE_ONESHOT);
 	cfg |= FIELD_PREP(ADS1018_CFG_DRATE_MASK, max_drate_mode);
 
-	if (chan->type == IIO_TEMP)
-		cfg |= ADS1018_CFG_TS_MODE_EN;
-
 	ads1018->tx_buf[0] = cpu_to_be16(cfg);
 	ret = spi_sync_transfer(ads1018->spi, xfer, ARRAY_SIZE(xfer));
 	if (ret)
@@ -495,14 +500,11 @@ static int ads1018_buffer_preenable(struct iio_dev *indio_dev)
 	drate = ads1018->chan_data[addr].data_rate_mode;
 
 	cfg = ADS1018_CFG_VALID;
-	cfg |= FIELD_PREP(ADS1018_CFG_MUX_MASK, addr);
+	cfg |= ads1018_cfg_input(&chip_info->channels[addr]);
 	cfg |= FIELD_PREP(ADS1018_CFG_PGA_MASK, pga);
 	cfg |= FIELD_PREP(ADS1018_CFG_MODE_MASK, ADS1018_MODE_CONTINUOUS);
 	cfg |= FIELD_PREP(ADS1018_CFG_DRATE_MASK, drate);
 
-	if (chip_info->channels[addr].type == IIO_TEMP)
-		cfg |= ADS1018_CFG_TS_MODE_EN;
-
 	ads1018->tx_buf[0] = cpu_to_be16(cfg);
 	ads1018->tx_buf[1] = 0;
 

---
base-commit: 3d5fc6629ce1a906615410a86a5410d2722693ec
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/jic23/iio.git togreg
change-id: 20261210-ti-ads1018-temp-mux-e36cc8d9b72d

Best regards,
--  
David Lechner (TI) <dlechner@baylibre.com>

