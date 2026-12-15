Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337794;
	b=PXd8HiDP/wtYpf0pskYSKIn92D1y57rnUDpQ8KHo7MR7TATcR1+LziTBkc4T8ezz/uMo
	 eeQGnWnf3atl+gzkn/YwVresdXzygvCwTDmfEiOYvYHGmNFSRTNK9FWv2mc2ERWpHPGrR
	 mQ76pEhDX5REumi8cAUWQuoVGY9z6tz8NwYJ8k6iDW+KrxPouTvvh23UcRmPVIWV9fAfZ
	 tbGSNBJo1oimONZdOwYfC4PSiA/AP5f+523rquJHC0ONwYTLp8gg8aoXqqVtXRtf8SwtP
	 YENyUFiVzFeqz5195eDN7mSdGbnhr71zAiGX7g1+P3XEyOKC0B49n1L0R2vN+d91OYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337794;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZWBhnAkVO2MDlIwX0vYagb03AafKfD882paFLBPw1Bs=;
	b=dd/6qWF3NTzpNfzwkywX65dPVxHaWO0lmemEAofbEu1msvWD6PyjqHx2YgNloRXcVSn9
	 OYgrYUAdMJvqpoROMhgm3zGt7XmtHT3QQYyuh3U+Oc4XmU4hJc7t0UQU+CrmxQhZF4eWj
	 fscnQMgUXzL/NfcGDvngGXrdGAL/poKlLbphpW8/2vEY1xpblNGPDOLaan5j8elY1Woa/
	 YvBGb6klSs5OJ26xWvz4FuLw3HuVLJTbCYpBBceSXNTg6p1IvxhYH94P59w7aXEgfPzk6
	 5MY53kjW3ANE2dDh6aKJcmtK+8qEn+7Eb1vQXVRJAuXTSa4uqSJ2QM1f/KOaFJvqFkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=teslabs.com;
	spf=fail smtp.mailfrom=teslabs.com;
	dkim=pass header.d=teslabs-com.20260707.gappssmtp.com header.i=@teslabs-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="F9r2CXX/";
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15CFA606A33C
	for <linux-iio@vger.kernel.org>; Tue, 15 Dec 2026 12:29:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15CFA606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=teslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=teslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=teslabs-com.20260707.gappssmtp.com header.i=@teslabs-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=F9r2CXX/
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-492f0a1b685so613681f8f.0
        for <linux-iio@vger.kernel.org>; Tue, 15 Dec 2026 04:29:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=teslabs-com.20260707.gappssmtp.com; s=20260707; t=1797337792; x=1797942592; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZWBhnAkVO2MDlIwX0vYagb03AafKfD882paFLBPw1Bs=;
        b=F9r2CXX/VAeV5whcScMJItiuVgvJ0vTVIGU9Eb8yj18p3jp4qYRh1yZ1nHE3EU1XpZ
         dC0jnEcuzNrm0Hcdxi1AWgPnjXRyhYxmIVYSaIxnXdmjF0gRAWqv7QsLyzXrjCvmt913
         bETJEsjl5/kudX0mvKFmQfLXl+zx0I8yzrUun4yH2ZC1adl+VUmrxRekEAshSabLECOf
         TaX8EiZrbh5WSsdqcNGgC89kTkJX7iGxmhRkLx0JVc+VU/Y43qYX/uc/E2bzdx2YOspF
         oJmpdqwrTtIk32vnq0i3P5YkB2ZBv5vrsEHpW5FPoKUbd0efLACyAUPqCsLRK23z58Mc
         CxCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337792; x=1797942592;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZWBhnAkVO2MDlIwX0vYagb03AafKfD882paFLBPw1Bs=;
        b=IP08wMkVNkTt/FMp37M/mwomxN/PRuU3pjYNGDxawl5HCl7MlNIpgPxzFrP9I0xbpF
         2VNUKuHddvQKbrBzaiKyv9GGQyyVGzHGuAZ3sJ3g5adqMAdS6A9NAvfodkCX63Tk5jH2
         IgB8giqMvjKeYxODRRzr1duu1HbKlWr/edFn8w8LrBi7a3qKZdqtanaM1dA4dOpUGSL2
         jySqH/4UKy9y/dEKUeTBl1jNwwdXrloB8OhYcy0EpnnWDCW0Ky5YWCZ3RVxwOLaYeXAw
         mw018cmqn9jAwUtci7H97TxIoGYSZOIEcl3BRNU1bjQi+1PDWAIKqjFQQHuqBSMlGl8Y
         3ZtA==
X-Forwarded-Encrypted: i=1; AL+hErGUGzZ0uttATvpD2hQo1iN7WK5WVJRa3ABFad8PqTlh8K+BO4juM07a0qWyDuD6e48myNRKMRUwVF0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEnbkVmdznQ6V1qgPUwD1/mMr252AIT9XSjZDlXKIA2jE2WhQZ/
	2rowOlmSM1SrRqkwjihWZnyn8I6M+5WoUyhoJNspqvv+45qRuXHjU2x+yMa4hBT69yY=
X-Gm-Gg: AZFdTZdVhbDwvnyjwMaPafMng5DO6uLBBjEhcUAi+SxqN7NbNia3/RsgGG01DhDjYXE
	zbSf9eCH8vh159WA9OZtub56E4x9mvgjrEnvPkVUFjkvg9ADvrxuEf/eb7YJpWohtIkR0Lv9rfi
	dm/ukh445SEoqMVOfKS9EcT7zYQhZvoM6Bk7kfIlXHIfnS+XWVRkyJ0e/CRHbeXyGFTT8ocYUa5
	sqdHLwIexMciUS9YDXZLKT1jb0If7/u4HS0OhBYlidI3fvKLKJ+yGgVDTB2IyNFcNM41gp9DfUX
	xhl3Nop+rnJZ1yeU607RcMfdWMbEoF6eDQ1z+zs3tQed5rmYVcKXJSfW5YBjrG5XjZJ4Yz/gH5j
	TWRdbx9wlSjjnb+F74v+N+Ry96HKGLhWarFAoame980wvv+Ty3oZE0PxbFAgjojLPR8MjS+j2nA
	w1lnRhYiX2mCbDlIrpMMQJov17F6DbQipmxXg5j0HTN4RH1gdtHUxiD59jqZXjRQ3JyHWOA66yp
	jOWZ69aFWHm3rLKQqZrRHh6qg7BTIoGj/+S1iBS25S9+jHIXZ/hvtJri8iqMWN82yQ1RUHhTiSr
	5z65j8cHU3Yfl+f2ys3VnwW0qpyJgzCscZBRgVXdp97Se2izqbrlipKHZmKoxdQHl+899Zq5i0b
	iaH75nmsCWHWiEiy4s1rpFCIADLZsKbc=
X-Received: by 2002:a05:6000:2406:b0:490:88e5:92d6 with SMTP id ffacd0b85a97d-4e92502a7a4mr3149874f8f.49.1797337792542;
        Tue, 15 Dec 2026 04:29:52 -0800 (PST)
Received: from localhost.localdomain ([139.47.122.46])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e97176e7b5sm2344923f8f.20.2026.12.15.04.29.51
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 04:29:52 -0800 (PST)
From: Gerard Marull-Paretas <gerard@teslabs.com>
To: jic23@kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH 2/2] iio: magnetometer: mag3110: Add mount matrix support
Date: Tue, 15 Dec 2026 13:29:48 +0100
Message-ID: <20261215122948.81882-3-gerard@teslabs.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261215122948.81882-1-gerard@teslabs.com>
References: <20261215122948.81882-1-gerard@teslabs.com>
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

Signed-off-by: Gerard Marull-Paretas <gerard@teslabs.com>
---
 drivers/iio/magnetometer/mag3110.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/iio/magnetometer/mag3110.c b/drivers/iio/magnetometer/mag3110.c
index 479a12ece8f6..9f36db8d31a7 100644
--- a/drivers/iio/magnetometer/mag3110.c
+++ b/drivers/iio/magnetometer/mag3110.c
@@ -57,6 +57,7 @@ struct mag3110_data {
 	int sleep_val;
 	struct regulator *vdd_reg;
 	struct regulator *vddio_reg;
+	struct iio_mount_matrix orientation;
 	/* Ensure natural alignment of timestamp */
 	struct {
 		__be16 channels[3];
@@ -412,6 +413,20 @@ static irqreturn_t mag3110_trigger_handler(int irq, void *p)
 	return IRQ_HANDLED;
 }
 
+static const struct iio_mount_matrix *
+mag3110_get_mount_matrix(const struct iio_dev *indio_dev,
+			 const struct iio_chan_spec *chan)
+{
+	struct mag3110_data *data = iio_priv(indio_dev);
+
+	return &data->orientation;
+}
+
+static const struct iio_chan_spec_ext_info mag3110_ext_info[] = {
+	IIO_MOUNT_MATRIX(IIO_SHARED_BY_DIR, mag3110_get_mount_matrix),
+	{ }
+};
+
 #define MAG3110_CHANNEL(axis, idx) { \
 	.type = IIO_MAGN, \
 	.modified = 1, \
@@ -420,6 +435,7 @@ static irqreturn_t mag3110_trigger_handler(int irq, void *p)
 		BIT(IIO_CHAN_INFO_CALIBBIAS), \
 	.info_mask_shared_by_type = BIT(IIO_CHAN_INFO_SAMP_FREQ) | \
 		BIT(IIO_CHAN_INFO_SCALE), \
+	.ext_info = mag3110_ext_info, \
 	.scan_index = idx, \
 	.scan_type = { \
 		.sign = 's', \
@@ -477,6 +493,11 @@ static int mag3110_probe(struct i2c_client *client)
 
 	data = iio_priv(indio_dev);
 
+	ret = iio_read_mount_matrix(&client->dev, &data->orientation);
+	if (ret)
+		return dev_err_probe(&client->dev, ret,
+				     "failed to read mount matrix\n");
+
 	data->vdd_reg = devm_regulator_get(&client->dev, "vdd");
 	if (IS_ERR(data->vdd_reg))
 		return dev_err_probe(&client->dev, PTR_ERR(data->vdd_reg),
-- 
2.45.2

