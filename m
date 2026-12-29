Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798580292;
	b=JvehTIFt2X1ar/UucgsXI5whuS7oN9fO6U2XIb/4d3/ycl4OeT4cvkBMOzWHmwSPt9HB
	 5Z80MGzhATccVmFG8S3F/I5A6sQN6yqBR9uO/C12O+0w6BIP0e7b9ErbnCqOV3B51zwn3
	 DfOtoVsCjzfd5P4LaJmY0iP6P5LxkVOHBYx5G0/83sZFG2IVHB+v9qpUFVDw6ubbiP5g8
	 Ef5Ym6kQhGZDp7P+RFIvqceYYr3nZE70ScPl3Wl8cLNA2jiXJ3RXn7DabaHNh9h+AKB0S
	 WMyfPA60hankowq8amogEsCYyi2GHmwSyoz3nNwsQI1T6Bioxyaz/PbkVsrcFwNwgEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798580292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=3EuGRgRByJBAb0uzMSj2VEZuJNqvjekxD1GhctPGw6E=;
	b=VHyXDDaBB7DAr0xQr1kViFURu/7GcZNUmlhmel9gBc85BDXHESoyk11fLH/+KGwk1BUP
	 0PSCgHcIOnePfGrjdQP9z8DrQ32GtN2/fJmloLnvSioVMIZKzXC/E/AYpnvbyqk/rJOp1
	 tx7oIcAvidVkyrBFkHUKQjKEsYs8Mkk/PB1OFUcuKaRthLdAe7nUZwJHiXOt06srFzNHX
	 oBvncv8wyY+5OihQ2wMkzPCrH/2LV4p1W9HmnipO8IKRoVcItgQ5QkiFXCr0eO8YO47J7
	 DcYhwriSgnvz7eMPgey1x5tQ+RHSBbr2RIqd7AvGJo5aeVra8U0H/dHxHVJf6quUxUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0wKrOPB0;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 904F5606A31F
	for <linux-iio@vger.kernel.org>; Tue, 29 Dec 2026 21:38:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 904F5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0wKrOPB0
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso51835295e9.1
        for <linux-iio@vger.kernel.org>; Tue, 29 Dec 2026 13:38:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798580290; x=1799185090; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3EuGRgRByJBAb0uzMSj2VEZuJNqvjekxD1GhctPGw6E=;
        b=0wKrOPB0pUYUaiM+PEWPTxYChaNLQ8d0WBHFYKFlL0eneLNczyQyhiSvxsVi3FiZJa
         xLOZK9HNpQ+JjiUeYUxo871L8f+LkcvL5u4ArXm5pv1I9mO6jxmInEBVMdWJzyVaOANN
         mCQ69fCzi0NIEe7OMFX+DbsztB6WD2/NMEHhtaGnWcjEfvFqDahIppDT0H9+n/K+fmfD
         Ab2dayLDlHA8Bo6PQkcENuQ1ynVNPOtYcgH9BA+/B6ez0fkYJlbG/citm9y7SOIHrA4F
         PVRT0j0m2NJ51JRVug98VypoZU4PUbjYdWzTbVXAtH3obED2rAKGhfZ7L+aDfcXPDvze
         CF0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798580290; x=1799185090;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3EuGRgRByJBAb0uzMSj2VEZuJNqvjekxD1GhctPGw6E=;
        b=JRJXZL2wuMgaFsAxAZE/cBbwvX/6letYa9evFBKKPbA8JmpD1T71MGE5S0beWO8P0j
         QHAk0FO4o4jO4brEy7wQK/vaJaq8jfpGuQW0pFiVYHB/hp96Cy3hG8ZMC0WTD7YyJPeS
         BLMWQuwn68m6ue2Z7aMVoPtaLQeWyrd7pW7BBWYnparoaNqrhhAYqPrQUwEaoCE084Ng
         SO4GJaDan2fwGw+CFuev/KWogNWNu8mBhyjndFSDc8ONbJhR2V2k61vEf9WCwt+7AfMN
         i6RK5gQWx6ID42Lw0tCZM1y8nc6yK4Vyh5CI+IL2VY4LoDLa2iYnSCdhkX1cCgYybw3o
         lIzg==
X-Gm-Message-State: AB4q+uFfMd/3/QzgPBH++7XdDxjmVHo7E30wiRnGvSn5q6dJdmbJNSju
	DQMZs9wH5B/nT1HcgjlYoj70c0G1EsKq5TdnB/ap1ZImZ1hBhwlS5YPfBhCzOqqt
X-Gm-Gg: AZFdTZdFBS4NvV4yePLEuBNOAs6GWcs+nM7HiPL2RAGWOP5cDG3NB3kd244LQkiLzQy
	z6eIXybdFvF1JqV023/xLpoZAxgDt2UNL9gWdwqEMKbtBWPw1wY1RJxV53aDHdEdH+iB4lq5smF
	QL6/2F9jYAwpWXoCVhx4X9gIZ0B7GTegSM5kwULq+1Vkxf20zBH0UPHoIuE7d5XXE7R5x0C5M2w
	j8e91cdRDB1yjTIaoKw9dLPQvDVpJAaelnpnc8TIHWXx5TrsEvQnfAcecsFe7G9qxw82KcfdAZp
	DpKNHP9MdMc7K6zrLz8W1rHkNHLVXKee6O+zeD8rygFkBWUbTaaanNjBqHsXoWjhi23AmcMjD1r
	kQ80LXNuqu7LCiTH281qhrCT3DcfHUUAuyj3dik7csVFOR1lgj5SlPt/vlHW/8lrH++mrx132zu
	CxML8BrG8AnUcAMJvuAxk3nNZsOKWFTWlhD4iSZDXdz4QX715S2spefE0h+cewHlz970EK+GaEn
	vXbhygKb5U3ZHz6lfA2X1jWrVtg9mlMlmEce/tPBfQK2kk2MxSlwzX9c0F8ysDD8ujUFpuicQ6e
	CvBU+Qi8JHt3CM6ffvXHAoA8vfH+SLieCAv6kcFZpoT9sUeftFnpliBj+RN+/Bv0CXVrygq+Enk
	jU/6+5zyE3as=
X-Received: by 2002:a05:600c:4e45:b0:4bd:c9a2:a608 with SMTP id 5b1f17b1804b1-4bdcf8e4b2dmr378569465e9.32.1798580289888;
        Tue, 29 Dec 2026 13:38:09 -0800 (PST)
Received: from localhost.localdomain ([196.235.226.242])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0e76c8086sm44799515f8f.55.2026.12.29.13.38.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 13:38:09 -0800 (PST)
From: Salah Triki <salah.triki@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Salah Triki <salah.triki@gmail.com>
Subject: [PATCH] iio: adc: ti_am335x_adc: check dmaengine_submit() error and propagate DMA start failure
Date: Tue, 29 Dec 2026 22:37:55 +0100
Message-ID: <20261229213756.34264-1-salah.triki@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Check dma_submit_error() on the cookie returned by dmaengine_submit() in
tiadc_start_dma() before issuing pending transfers, and check the return
value of dmaengine_slave_config().

Propagate tiadc_start_dma() errors from tiadc_buffer_postenable() and
reset buffer_en_ch_steps and total_ch_enabled so adc_dev is not left in an
inconsistent state when DMA setup fails.

Fixes: f438b9da75eb ("drivers: iio: ti_am335x_adc: add dma support")
Signed-off-by: Salah Triki <salah.triki@gmail.com>
---
 drivers/iio/adc/ti_am335x_adc.c | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/drivers/iio/adc/ti_am335x_adc.c b/drivers/iio/adc/ti_am335x_adc.c
index 79885f50f3d1..c296a9298827 100644
--- a/drivers/iio/adc/ti_am335x_adc.c
+++ b/drivers/iio/adc/ti_am335x_adc.c
@@ -232,6 +232,7 @@ static int tiadc_start_dma(struct iio_dev *indio_dev)
 	struct tiadc_device *adc_dev = iio_priv(indio_dev);
 	struct tiadc_dma *dma = &adc_dev->dma;
 	struct dma_async_tx_descriptor *desc;
+	int ret;
 
 	dma->current_period = 0; /* We start to fill period 0 */
 
@@ -250,7 +251,9 @@ static int tiadc_start_dma(struct iio_dev *indio_dev)
 				     (dma->fifo_thresh + 1) * sizeof(u16));
 
 	dma->conf.src_maxburst = dma->fifo_thresh + 1;
-	dmaengine_slave_config(dma->chan, &dma->conf);
+	ret = dmaengine_slave_config(dma->chan, &dma->conf);
+	if (ret)
+		return ret;
 
 	desc = dmaengine_prep_dma_cyclic(dma->chan, dma->addr,
 					 dma->period_size * 2,
@@ -262,6 +265,9 @@ static int tiadc_start_dma(struct iio_dev *indio_dev)
 	dmaengine_desc_set_callback(desc, tiadc_dma_rx_complete, NULL, indio_dev);
 
 	dma->cookie = dmaengine_submit(desc);
+	ret = dma_submit_error(dma->cookie);
+	if (ret)
+		return ret;
 
 	dma_async_issue_pending(dma->chan);
 
@@ -301,6 +307,7 @@ static int tiadc_buffer_postenable(struct iio_dev *indio_dev)
 	unsigned int irq_enable;
 	unsigned int enb = 0;
 	u8 bit;
+	int ret;
 
 	tiadc_step_config(indio_dev);
 	for_each_set_bit(bit, indio_dev->active_scan_mask, adc_dev->channels) {
@@ -309,8 +316,14 @@ static int tiadc_buffer_postenable(struct iio_dev *indio_dev)
 	}
 	adc_dev->buffer_en_ch_steps = enb;
 
-	if (dma->chan)
-		tiadc_start_dma(indio_dev);
+	if (dma->chan) {
+		ret = tiadc_start_dma(indio_dev);
+		if (ret) {
+			adc_dev->buffer_en_ch_steps = 0;
+			adc_dev->total_ch_enabled = 0;
+			return ret;
+		}
+	}
 
 	am335x_tsc_se_set_cache(adc_dev->mfd_tscadc, enb);
 
-- 
2.43.0

