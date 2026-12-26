Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798304432;
	b=4iRylyWgcubx6baSIGDYwsxwfufyQuQkO15057iAv1TYPmMOxUwLovX4ulECpDbjwsZN
	 ptDwbeGleLhpcqSfqEuvbZg4T1txTQG3dPSNkvBo6k6uf1RGWtWhdALXvJiPGGD5Mh9YV
	 ZMLK38B2eD6vQWEOJhyv0n+AqurkoIk4hyKBRKn+0g8nqNFGq+yVRyJhsg3VCAKSETzke
	 O6jh1roAZhfgegOxcdUtALXUBGP3MJUiyZDTaSAmPNPFmAjvGcg/XuO0+mQY0kpSkXCUu
	 LI5CpwF87l8xFX0EIItx/vzKYmUbka/1Mz1WRfHUo6uYD0jw+mpZy9wtEwNU9QsqKnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798304432;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=dT+5/SlWXIHsTR3UoFwYR3lPVco8V3b5R81KEzCTvRU=;
	b=Df6YpASGYjVXIglYl/WmnZefcEhp5rRlmgLGNRmmzFVssVJKfYJN8x3tj9r8AjVhHOif
	 30F2Ij12zC3IKG9YvIv1r7dhnu31Bi4y05jWLP0krk9Sg9X/HDora9NucNoTnB/jQHHgj
	 7Av7gaCUGMs1zNgkP1ZTjEcX6vV3VYjBCG4Ga6Bfl8e0+ex2RbeNU3H26p1fJzVut81op
	 VY+0Qihu+43aBIyVmCMFBLMIoONgJhyJ/N1N1vgeTmhNfafFtuY4yKPY/GStpXEmwCv2F
	 mluFgCpV3ASKE/Dzzy8s89aWogeHBk2kLNeK2rG7nM9VjoPniIJYPmG0Sj10dWGPl7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C7A4w1mg;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2BAC606A31A
	for <linux-iio@vger.kernel.org>; Sat, 26 Dec 2026 17:00:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2BAC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C7A4w1mg
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so5871611c88.1
        for <linux-iio@vger.kernel.org>; Sat, 26 Dec 2026 09:00:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798304431; x=1798909231; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dT+5/SlWXIHsTR3UoFwYR3lPVco8V3b5R81KEzCTvRU=;
        b=C7A4w1mg+vUGgICYT9IRXkUNCQCRd0oioq3amt4roC9ef+RR7+U4+B5hpZ2GaHP41s
         hNI1QA4902BvV9WtZ0K/UJzp2vukAcFcCUmOVy7sKkX11MpJkR4N9CzwUkEuAjyWia4t
         qNTuI7BJpczl0RUfahgZX/3gMx+06Io/xRp7UJQN23X1JKTkdeNAHARgJHGRNh6mpNGP
         I/ghmZStfFg3sgu/78v8RrwDt6XWHZlhHLqgC/xamuFb93a91W1IsVzNejSzgiCg0Ojs
         YIOPUvRZiLOjqKNIha7rMsfn5UBcQA3ih1SOZxguGSWPHC5awfPQwxEhd6gBSYBdkCKH
         6TXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798304431; x=1798909231;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dT+5/SlWXIHsTR3UoFwYR3lPVco8V3b5R81KEzCTvRU=;
        b=0zQhsAE3rX0sdCqv2G1epaLoZgy5R0FandKrkhRmYJmQt23v/AcPB0jj+fSQZ15u36
         kWhrqwjgZ6NbSjRxa1AaQWP3TsK5EHm/Q3I43huRt+MouuVEeuoNvbh4cuN9iB9Y/C3H
         rwBUzRaesOZABhmFzD03OBn69dlh3emPN131RhOPzPYVz2o4Ocsx6eOJORb68AohVw+M
         vqPLcAcSXaPKCMlHsNppIYIFIYGxj1CEHXql75dyNQofntZMJzWO/qbjilTpMO1wj7Rp
         karl7YMTUyE/0Pc66AH6XJtZmeUjMHxw+w2XRcvQPzt4jsf8LTr1B5QwhD5af2zThbpU
         Rbog==
X-Gm-Message-State: AB4q+uENsWAXyzoATldU1LBd3ZHiMhJGGlwGTO4lF4PDbiKNeU1KNEod
	XSpbwSB90FX7zrsfP075yqKCB8k/lFT9pC6KRTfrBF8Ya8/WPBmPgDp6nYj1etko
X-Gm-Gg: AZFdTZe0pcSq43MjDnxeJdV7n7aylLDDF8G6bh1CGk4qw9Ph9bS0uJuK71oSaKK6J2Z
	/7y8R4XPwIS3Zu/fx7YREdTci4smqvao8vjbx8q/FRy5czFoZenQMCdLLshd5Ce99XB/wH5GO6x
	Ye6w6TAP7pWNawUyATetzoxxiTwfx9ZhHT736nXQHDoPOBjyeOjx3+GrNVBtewheYMozA0BF59D
	FWWKkIe5hGsVEG2H8A+P2MtA3pfV/+vDXpBkuGMipvFrGOl8g5U+KbicBOMH5p0gsQPSD3nD13P
	ENqtALJV/qkJ7h5kC/yPN08JlkBFLzze6rGoDGhusP0Lq/QthkaocYNZ7U/gBP7lDh+wdCUKjYT
	leqYVKU/eodpJVCEwIUNx3n+l/aqwbCPiuDQravSqnzBm63xffbMJko+d90Id3O1XRtoGX68jbw
	UDCuLuLs4AHUIltS3Q6KcMSIZXhgqO4G0FJbGP66tk6sSqM6Ayi1+KfoeiT3DoZ+D/z+cFPUtlg
	U/ugMoTQIo5RV6f8WbipecH25tJDlvEX6aLF5knfBd+bHwFxtVQha5IZnQ+PH8yP0yPu+dKaKFD
	qj3fgY+EZOUeQZvKwFsYfbcBGMQYpeNmLuR2NYrQTuso2+cmskzyYNtHvxK9CeyEuEP/PSipaWs
	mJTXgX7xJgIPoQL60c3Z0mk+RCnvcvZwF7LYROxlveivHg5yI
X-Received: by 2002:a05:701b:4192:20b0:1b7:8093:dd15 with SMTP id a92af1059eb24-1c9b7bc8242mr14750179c88.19.1798304428657;
        Sat, 26 Dec 2026 09:00:28 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:550c:e6fd:8f14:e269])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm66247450c88.12.2026.12.26.09.00.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 09:00:28 -0800 (PST)
From: Aryan Sinha <sinha.aryan03@gmail.com>
To: linux-iio@vger.kernel.org
Cc: Aryan Sinha <sinha.aryan03@gmail.com>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>
Subject: [PATCH] iio: adc: nxp-sar-adc: Don't return old data when interrupted
Date: Sat, 26 Dec 2026 22:29:36 +0530
Message-ID: <20261226170022.3020-1-sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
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

the function wait_for_completion_interruptible_timeout() returns -ERESTARTSYS 
when a signal arrives, but only the timeout is checked in it. The raw read then
succeeds and gives the value of an earlier conversion and also maybe even from
another channel.

Hence Return the error in that case and fix it.

Fixes: 4434072a893e ("iio: adc: Add the NXP SAR ADC support for the s32g2/3 platforms")
Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>
---
 drivers/iio/adc/nxp-sar-adc.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/adc/nxp-sar-adc.c b/drivers/iio/adc/nxp-sar-adc.c
index 82d8d921b..7d7bf46fa 100644
--- a/drivers/iio/adc/nxp-sar-adc.c
+++ b/drivers/iio/adc/nxp-sar-adc.c
@@ -493,6 +493,7 @@ static int nxp_sar_adc_start_conversion(struct nxp_sar_adc *info, bool raw)
 
 static int nxp_sar_adc_read_channel(struct nxp_sar_adc *info, int channel)
 {
+	long time_left;
 	int ret;
 
 	info->current_channel = channel;
@@ -505,9 +506,12 @@ static int nxp_sar_adc_read_channel(struct nxp_sar_adc *info, int channel)
 	if (ret < 0)
 		goto out_disable;
 
-	if (!wait_for_completion_interruptible_timeout(&info->completion,
-						       NXP_SAR_ADC_CONV_TIMEOUT))
+	time_left = wait_for_completion_interruptible_timeout(&info->completion,
+							      NXP_SAR_ADC_CONV_TIMEOUT);
+	if (!time_left)
 		ret = -ETIMEDOUT;
+	else if (time_left < 0)
+		ret = time_left;
 
 	nxp_sar_adc_stop_conversion(info);
 
-- 
2.46.0

