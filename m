Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796317022;
	b=geM2+ZBt9mVpCb//VlqnZsVgRaudag15fchXe5Sf+/33lHxF6DiV9smX3bVQQ8oMmGek
	 6Jfp4CCOZeAYVmUEdC9tdcZLmQKsdE/u1BUPMzL7mb8pBfqjZTnIYHNBuhVxeDj/elnb5
	 rvTOfshbVNk6wqjo/eFFlJGk39EZv8oHn7rikkkOOXkl0LSY6psMp108RZhCutEUqkaBy
	 HV4rGFZ8C8hn2FyIjNS/NEyusYfCOsdhohqhjiLvZHLDSdP313YrZ+NjdrkC3Dgf75K6w
	 amuSFHdpLiZZHN8TTuAxM3J7HA+fr37QpWBjIpwkFD8DXJ2mcF8o1jQd3sGFQPJW4dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317022;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Rixv3Y5x6DEIItJ2NkL8kKJrTv4zraD+ZduXZ4/lWho=;
	b=pHCH2tTtva9SaarkT0OI7AvFOaU5e+fV3tVmgUvYJHFtnx5HbtI0KQK6ufEFNpCNgwJZ
	 GOB95LJ0tfroE4JD4fWVDKVufXavu8OavxNmkWKuoUokAihRksCcb+LXcvpirqlc2qwKM
	 eUTvqIOSpYkjHE+fXZA7FzGGugj8PPv8k7hGD8YIVpycKssiybfa/9ExyPV3wGSUCHhvZ
	 iJTWU2Th2AtRh+3zgdGzrs+zyKcddGYeiMwfBIVKE/PzH1tdYffXgjWSodgQjwUy6f0l/
	 efq1vMsmNZvUXnQMaLGKQ8igIOg8GYWUwMWD0KIfLpX0yHmHeBV5CUC+7DXK670hU1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=teslabs.com;
	spf=fail smtp.mailfrom=teslabs.com;
	dkim=pass header.d=teslabs-com.20260707.gappssmtp.com header.i=@teslabs-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qjYoqBaz;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECA0C606A322
	for <linux-iio@vger.kernel.org>; Thu,  3 Dec 2026 16:57:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECA0C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=teslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=teslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=teslabs-com.20260707.gappssmtp.com header.i=@teslabs-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qjYoqBaz
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so78575f8f.0
        for <linux-iio@vger.kernel.org>; Thu, 03 Dec 2026 08:57:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=teslabs-com.20260707.gappssmtp.com; s=20260707; t=1796317020; x=1796921820; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rixv3Y5x6DEIItJ2NkL8kKJrTv4zraD+ZduXZ4/lWho=;
        b=qjYoqBazVr/2rpJw6+GeBsV7Ytd2Ir/QSam0trRhWX7Lmqw4TjUX1adCaZuFBkbhkY
         jTJm1Lx4OhzviZifLknOL3pHtxm26OoAEjyTHmQSpMFm3mGRjbxAHK+jJYjkvUuLIsOP
         FWSagUwms6mDdri8iEcUShY5k0PwCt6Myv2f1aF/x6xq6Uj5AdZOlDDRTDVMQ2E2HsyF
         Ewi8BLeTqj3zitad0dcnCWJN4vo8N3BnjFpRIqOGgysP0xp2IxVHxfh75f5ZDqhpWQBr
         K0bhSRfZpVMq2Z9bSyKYI/CydKrzVLdqKcRlbOB5ITbtm4fRmzQGkRYnCZ2Y0N5MP5o8
         EDyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796317020; x=1796921820;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rixv3Y5x6DEIItJ2NkL8kKJrTv4zraD+ZduXZ4/lWho=;
        b=hbJKfPrS05MmUfPNYny86JiQm8iuJepkLROL2SczgWGdDkegQzyLMftcpmkSXhGzih
         m+kHbzF2voyOxMrx+GDmEUn0IKoveggVclb0rfbjAVzpiE2YrI6TWNQPfoyOEw+8XCs6
         UMTcvbLjHLskbH7NjPr24Lej4m1PhMsn51+4FJiLX9zz2Ijo+z++pK0uJeMDnEHObfzN
         47s8X/DgnfuLmTbYJgkZylzb8Vr3MHSjWMD+SW1qhwvHlSLX2AMgABAeqgzbIvLXeI55
         sKt+eK0hvBkaUkfFA+uIg7B1ourG/mZ0VpkQIuppccqnyxa9V/rwoajeJw/cLDSFTAyt
         tApw==
X-Forwarded-Encrypted: i=1; AL+hErH+DHWkeUrEjfCLG3L4WeJ4uk2MM1/SQa9xe/+APWSKulWJ1KxennE9TrZFBy0s96BPfpp2VNqoX90=@vger.kernel.org
X-Gm-Message-State: APuU4Z9zXZaIJTa8MGUE6VjnxknxQL0efH5dAjjk+1Vximf3AKBYK4sX
	HfPmngrrXu/G1OxhS7ZT0+u9WOeZwPJlt/+54zf64rf7A3jrnAwLN970bc4K+77OWGw=
X-Gm-Gg: AZFdTZcgPzUk9T32D3FCrwXiNP7HsERC7wBsbUxyML+wvpasSkggtb4QOMGvVESAOej
	PPvJrZ6GPDFmy1uXFpO0M+XsKrP1bugHEydoaLQAlATMDxO39KfYUPV0fPwe2GyALmVRdQJpuYx
	HpkPdsXc1vkcBOBgF91GmlEcR5soyhhVq6aVzu8ErI4PLuLCbiYsdrflLO1j8tV+q47g6HpAsqd
	XE7rBOtIjOLXUvm+Sw59uBiJ5vO9AXCg8SkEHkSA7XhtrtwXMJsiqzMQtKqeey0g8OPaCedwtFe
	F+oQ8PeouF3X1Jk9skZoRb/OfQzSUsBXM0vtoGPgFD+IQAM8i+yz9Ap40rVqWI+/YOTEzk4Mde2
	87+wtvYGTJlEcm1aLWtVZ1jXsIPuCdvOVcS57NIh7dnIgeutNOqcJkaw/8XWWGh1iZKi5YOo4y9
	8iLJQHvcgrD2wa/UfH6+23LIEX1eBcJ9v2k1WzuKsFkD77oVwBxZbtsAWGLP4RSVFIGdlTkULvb
	m6v0H2Yzu1zNxYTByS5bukNim5NrJzfg94xOIFuB2k5QhT/+6k68UnNBmbLAXros5Fz8seNF7qU
	/o0CTtDEIB0VFQ/GyKBjXJgzxxhrxjy1WbGqiBCZooZhcabTI4HfsGV2tYYxY00tHXPkdDA04Cb
	rYd5nfM/XJ9Y=
X-Received: by 2002:a05:600c:1993:b0:4bb:8711:fcb9 with SMTP id 5b1f17b1804b1-4bb88941bcemr833612665e9.33.1796317020559;
        Thu, 03 Dec 2026 08:57:00 -0800 (PST)
Received: from localhost.localdomain ([139.47.121.129])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbdff50723sm135425405e9.0.2026.12.03.08.56.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 08:57:00 -0800 (PST)
From: Gerard Marull-Paretas <gerard@teslabs.com>
To: jic23@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	Frank.li@nxp.com,
	andriy.shevchenko@intel.com,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 4/4] iio: magnetometer: mmc5633: Add mount matrix support
Date: Thu,  3 Dec 2026 17:56:54 +0100
Message-ID: <20261203165654.54866-5-gerard@teslabs.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261203165654.54866-1-gerard@teslabs.com>
References: <20261203165654.54866-1-gerard@teslabs.com>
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

Read the mount matrix from the firmware and expose it, so that user
space can account for how the sensor is oriented on the board.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Gerard Marull-Paretas <gerard@teslabs.com>
---
 drivers/iio/magnetometer/mmc5633.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/drivers/iio/magnetometer/mmc5633.c b/drivers/iio/magnetometer/mmc5633.c
index 08bebc8eb5f6..26c99db1a13a 100644
--- a/drivers/iio/magnetometer/mmc5633.c
+++ b/drivers/iio/magnetometer/mmc5633.c
@@ -95,6 +95,7 @@ struct mmc5633_data {
 	struct regmap *regmap;
 	struct i3c_device *i3cdev;
 	struct mutex mutex; /* protect to finish one whole measurement */
+	struct iio_mount_matrix orientation;
 };
 
 static int mmc5633_samp_freq[][2] = {
@@ -104,6 +105,20 @@ static int mmc5633_samp_freq[][2] = {
 	{ 6, 600000 },
 };
 
+static const struct iio_mount_matrix *
+mmc5633_get_mount_matrix(const struct iio_dev *indio_dev,
+			 const struct iio_chan_spec *chan)
+{
+	struct mmc5633_data *data = iio_priv(indio_dev);
+
+	return &data->orientation;
+}
+
+static const struct iio_chan_spec_ext_info mmc5633_ext_info[] = {
+	IIO_MOUNT_MATRIX(IIO_SHARED_BY_DIR, mmc5633_get_mount_matrix),
+	{ }
+};
+
 #define MMC5633_CHANNEL(_axis) { \
 	.type = IIO_MAGN, \
 	.modified = 1, \
@@ -112,6 +127,7 @@ static int mmc5633_samp_freq[][2] = {
 	.info_mask_separate = BIT(IIO_CHAN_INFO_RAW), \
 	.info_mask_shared_by_type = BIT(IIO_CHAN_INFO_SAMP_FREQ) | \
 				    BIT(IIO_CHAN_INFO_SCALE), \
+	.ext_info = mmc5633_ext_info, \
 }
 
 static const struct iio_chan_spec mmc5633_channels[] = {
@@ -482,6 +498,10 @@ static int mmc5633_common_probe(struct regmap *regmap, char *name,
 	if (ret)
 		return ret;
 
+	ret = iio_read_mount_matrix(dev, &data->orientation);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to read mount matrix\n");
+
 	ret = devm_regulator_get_enable(dev, "vdd");
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to enable VDD regulator\n");
-- 
2.45.2

