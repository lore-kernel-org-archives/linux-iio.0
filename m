Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809617;
	b=t9lD7K0DedI9QgSVOs97Gl75QaNn6+RAGDdweQwCB8nV4l0HEGTSm93ewXyHt7aw9cKQ
	 egxOkR7V7TMKnQDLwnk6exKlCtthkmmKjulDJGU/Rv0mCKIDKf4URhLBGM1m5N9/EynbR
	 pwVGJDaDI2M5roRaAN8ewGjsgbPh/kPSdL+ROuKlmtCPHP/7fhkSDAdDYr7hgKCB4bnfM
	 0QHT46QpnkGMD/hcLZlkXt5kiBLphXZy/yM6FEYw3y/eavxESe5EVlOw6o/QflUJf+dbr
	 ZjApKMNoPTpth71aFMRE8mhmHe+vPKHhsDtxWamWQG1vQndwxE1sdL/+WLyXISH+sHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mfYeM/Bq7aNvadZZnB19Me8tDekxr+uZOORkWdo+mkc=;
	b=v25n+Z3t18syaoOLMZx4H17R1wbvod8Rkrlk+QSn0wd7QAlpp8byZMGmUR5fIBxGrqzC
	 sfW8ZhVYua1sGVCJ8XLTtNB7U/OLL0DhpcxettAjJvYuT0gMpurDU3UZDkUIyOW/r2axX
	 WNTVx9I0eEk+VSd/th2bDGU1mqpqU6UVuKcLa1iVfeUSRaV8l1VaTVolsB7KS3lMgoUgn
	 XUbldYPyZwB0WA7OpNL8npg8iJII2wYURwGeCX0MhqsxXnpYVQeESGfyirPn6XeJGQ5sD
	 f5jhWpnJksRwCllLb1kp+baDlg0IaYNJFLpIC7T2kf9MszKw8JB5kTVlAWjqrDbCdjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r5h6iBS8;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 981A8606A330
	for <linux-iio@vger.kernel.org>; Wed,  9 Dec 2026 09:46:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 981A8606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r5h6iBS8
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-3869f03af6aso1004812eec.1
        for <linux-iio@vger.kernel.org>; Wed, 09 Dec 2026 01:46:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796809616; x=1797414416; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mfYeM/Bq7aNvadZZnB19Me8tDekxr+uZOORkWdo+mkc=;
        b=r5h6iBS8PeCE9fPEWWHLus3w3s6OOpTiPKkzJcBBtdSZbC1WhxM8nnFbKxsPoNbfbr
         mwRGhKjVa0Wk+zc7D1jvJRRKwnaUvsUyqMgMeA+l5A55a5S6FNDLrbleDxZ+hZenMLSV
         23VGHM4Zz5q87I0kv4iy23QphhtwTLck/x2PTVJFBLopfH3pdaSwAKXcrDiJiBIWxEj4
         AusLqK+tZH9APqTBUGwa62iZTVkE6bcCOO8Ur4FDlCOIAmwrkTt9O2ecAmryRWOy3yBr
         EYXSM6MdYXWY7NxUoE2k8k5MSWz5YYJFDZ53qzYG+3ib40Vz+M8ncSNyD/VT/2YfDHMy
         6S9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796809616; x=1797414416;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mfYeM/Bq7aNvadZZnB19Me8tDekxr+uZOORkWdo+mkc=;
        b=pUB4+e4IHCFzQpaKgHeyejFsqvJJCZG1N3a95YZr5yTpiwkSLeDsjIMAp4wgE2xIGx
         kMVEKAtwk1v8zUW0bHC8jD2R1mZCVWlxDI2UWPLEd/7YU5JHw0PtJ5Igsq+ISbI3o7Gt
         eVua5P2tpPT/bTjMZUfuGe927zo1KScVdJWtgaKEXAMDKEWYaFIQwfw/HJiDSjoDORUM
         XSeoCZz0HYG0HyJcMZzmFD3+VL6hR2soFkVQUesKbRfrilPrDG96pMRb6mb8p11F74pz
         sBLs24G8n+J9a/RSAyaW26O1F0PaNqWhYilhhS/eKk67wmbOXxAalRQUX057d2KY3SiY
         ec/A==
X-Forwarded-Encrypted: i=1; AL+hErGa6AYNCw7vtSmr3CEXAJQUVT4C/drhLXr22Y9MKJNZ0FlJVpKZ3hFeLvxvF+TQI2E23ir/FC+urDE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQ4XN+YmY8Vh9/Z8TLLdj8a6M+JQx7RHfwVG9iDAIPIAuv1rek
	ycVFN3MtOyjcnmk9JXHoyM97IFFJwa5m6ywxqI0VtMLdfqp1y0aGAMbI
X-Gm-Gg: AZFdTZf/7RW7czyQZpvVhSQraVsz73qt/05UeZ5LECi3OaejIaTzvy1mh40xkIqxQo5
	TYo5fpaS7sViWbdxWsB3bBWSvs2La7pg4q9GOMVrrs9k8O2DIVrLumH6NUfNI8ViDLk7MeEPb8U
	gnBYFa0SUJE0CIerrfLW7UC8CDkhKXDr4FAIZ5CbP8P6l3fbnRfiNWBBPz118FA2wZGXRDBoC7/
	Byf8M2xdGb8Jt8ZPPtkcJ/jkKuBM0HkNIGv0o2+DoOkOUnvVZWk9MbKqfFbO3U85tPeYl8aRUwh
	o+RR1iqd/SPG0LcIg7PkxuvR/2kr2HlpxBjrPyGgfcUyV3CJKCJgAHEtUC708QwXKiYWsyfWN81
	n+f5IqFUQ7Y0FBH610dRBEgmwwu+Lt6GjE/B8aQOTeYuv6rK60jXfPhAXfiy7pJZpbM4cq35L9z
	Tpzu0E9qoH0gCLW+R8TdB6niJKoY8TzFZJRxryT+hXolhn1tkgA1uLhVGenGANv0vZ5nSkmKmFq
	CC/Hy03lc8qtHCg/kf6sIfcbj8ul98mIQ+HoEQDbdq+QN1t8rzcBeLzyKCs+zgOEc03QCtIl46Z
	o18riB0oNpZI7mlHJI+IfPoTtXZ3mFjP+OIdTo3QrF4FLyq3NglzRzXelBDV6+BS0IYZ1nb4SWv
	rRN/nik7hpTBo4ncCfVKWpvwscBhBC11PtjL1/pmbACLc2Bntr2cnw0iJlW+66N8nQu7dpLpA/b
	JIFnUokGPP6ByhEfEhsOsvCImCUYhdU5+DbogCAckL8fbsKLF3O2woV+8i3ThDGsrQ
X-Received: by 2002:a05:7300:e9d5:10b0:386:d466:51f1 with SMTP id 5a478bee46e88-389abec5a7fmr5482678eec.4.1796809615547;
        Wed, 09 Dec 2026 01:46:55 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becad15fsm7077226eec.2.2026.12.09.01.46.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:46:55 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Gwendal Grignou <gwendal@chromium.org>,
	Stephen Boyd <swboyd@chromium.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Arnav Kapoor <kapoorarnav43@gmail.com>
Subject: [PATCH 2/2] iio: proximity: sx9324: use an int array for the sampling frequency table
Date: Wed,  9 Dec 2026 15:15:36 +0530
Message-ID: <20261209094636.7679-3-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209094636.7679-1-kapoorarnav43@gmail.com>
References: <20261209094636.7679-1-kapoorarnav43@gmail.com>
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

sx9324_samp_freq_table[] is an array of struct { int val; int val2; }
that read_avail() hands to the IIO core by casting it to int *. That
relies on the struct having no padding, and the cast drops const.
Declare it as an array of int[2], as commit ca86ac56df73 ("iio:
proximity: sx9360: use an int array for the sampling frequency range")
did for sx9360.

No functional change.
Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>
---
 drivers/iio/proximity/sx9324.c | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/drivers/iio/proximity/sx9324.c b/drivers/iio/proximity/sx9324.c
index 762c327063f9..7312b1d9ed05 100644
--- a/drivers/iio/proximity/sx9324.c
+++ b/drivers/iio/proximity/sx9324.c
@@ -241,10 +241,7 @@ static const struct iio_chan_spec sx9324_channels[] = {
  * Each entry contains the integer part (val) and the fractional part, in micro
  * seconds. It conforms to the IIO output IIO_VAL_INT_PLUS_MICRO.
  */
-static const struct {
-	int val;
-	int val2;
-} sx9324_samp_freq_table[] = {
+static const int sx9324_samp_freq_table[][2] = {
 	{ 1000, 0 },  /* 00000: Min (no idle time) */
 	{ 500, 0 },  /* 00001: 2 ms */
 	{ 250, 0 },  /* 00010: 4 ms */
@@ -424,8 +421,8 @@ static int sx9324_read_samp_freq(struct sx_common_data *data,
 		return ret;
 
 	regval = FIELD_GET(SX9324_REG_GNRL_CTRL0_SCANPERIOD_MASK, regval);
-	*val = sx9324_samp_freq_table[regval].val;
-	*val2 = sx9324_samp_freq_table[regval].val2;
+	*val = sx9324_samp_freq_table[regval][0];
+	*val2 = sx9324_samp_freq_table[regval][1];
 
 	return IIO_VAL_INT_PLUS_MICRO;
 }
@@ -478,7 +475,7 @@ static int sx9324_read_avail(struct iio_dev *indio_dev,
 	case IIO_CHAN_INFO_SAMP_FREQ:
 		*type = IIO_VAL_INT_PLUS_MICRO;
 		*length = ARRAY_SIZE(sx9324_samp_freq_table) * 2;
-		*vals = (int *)sx9324_samp_freq_table;
+		*vals = (const int *)sx9324_samp_freq_table;
 		return IIO_AVAIL_LIST;
 	default:
 		return -EINVAL;
@@ -491,8 +488,8 @@ static int sx9324_set_samp_freq(struct sx_common_data *data,
 	int i;
 
 	for (i = 0; i < ARRAY_SIZE(sx9324_samp_freq_table); i++)
-		if (val == sx9324_samp_freq_table[i].val &&
-		    val2 == sx9324_samp_freq_table[i].val2)
+		if (val == sx9324_samp_freq_table[i][0] &&
+		    val2 == sx9324_samp_freq_table[i][1])
 			break;
 
 	if (i == ARRAY_SIZE(sx9324_samp_freq_table))
-- 
2.53.0

