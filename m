Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797951946;
	b=YNkepTFksJnhzn13HzcnLmdeW9ppQew/LrF1+DQDbKW9ShsPcwC+QM2sGxnTOUvzZhP0
	 R6U0VwTOIvzV0VrTSyMxvnr8QMqGTUv9k4QHAjvP7PcRzy5coO9YJKmGavWTCgaNr86KC
	 5jkqLx0seeoei1RGWCVl1YbsGSwuptUFEvgM2JHZjXyH1vUYFFDXvO/uRr68K8cSJs4nH
	 0UbmgKpyR1omwcSOZXg2x5Y1eN2A1rgcQxQQSSH+O84HY6P6A+ztlFDIlTH92O2WqQIW2
	 BLIUzZTMPkJJaqCwrctx8mhKKpDmvI0wlCIBlUFs9byPSFU+my9ystqTYN9NFkXq79g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951946;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=CDLePMgUzc1lWH2t2h8aDutjbxXo6iNlOCdvzisy20Q=;
	b=dhaSUP7wiNNQW76AOsAd4eIt6QA1Tav/J09Ifb0JS/MFXw6j6CRcaaFFWS2FO410sa34
	 YmTJals1Pw+tIJhpJP9kKlj4aYGsVFfOHeWEn3FRXbj04J6Zn9Pt+sc2WKVH9BNoKJy48
	 Le4igObvX/5vOiHPfZsDbs0gAqK8pS8Wr/z59XvOqodlHxY1fGOjyJiFd2r9EHb/BNTJB
	 vPqmbvTXax1ZyQ3nhiQ5/X5piiJo0On1Mi+NN75u30KtxpI5nhORXY9hnpy15QKrKcll3
	 6LtxWZ7WoQMakQG2zBWAOYPVkqk5ZwOzeFgqw2xvfUWpwTonJf590Kcw9gORDbZG4xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="CKAO/3kC";
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00E99606A697
	for <linux-iio@vger.kernel.org>; Tue, 22 Dec 2026 15:05:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00E99606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CKAO/3kC
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5d60183f9so816876c88.1
        for <linux-iio@vger.kernel.org>; Tue, 22 Dec 2026 07:05:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797951944; x=1798556744; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CDLePMgUzc1lWH2t2h8aDutjbxXo6iNlOCdvzisy20Q=;
        b=CKAO/3kC2xXmvNz3atypqK6cK9sixmfL6+KlCnoyaEiQgkQ2fmaoqDu+GB+s5GtQ4O
         twonRm+jRRye2VFjXqJGZhtdYYbKGGX25o/FSQ2+dE6H6CA8AEMdYe0QCEureDAGJH2m
         zNw1fkfL+f0p6SMaqQsiy7n0kpkemI1RawNhU2pvQRyKYXcCoke8xBmHQJRZmKE+iIaV
         TWr5BM2LL8ATv+kqC97ny4LKZ3J8mP/TOBuoM7DODsEC8mnDiYMJCrFOtG5RVKqTRDzM
         TWB9AtIbOANu22DmojXo4xUc6nm7qMnAiV3lcLDfPN2qCqBJuPVOLUbx4cUiao0P+z5p
         cV2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797951944; x=1798556744;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=CDLePMgUzc1lWH2t2h8aDutjbxXo6iNlOCdvzisy20Q=;
        b=rRp3MlyvnhHHDasLH33/IwmVF9YrzWBi0WB86VhrV7bHk2OZumBt7biA+lWYSNp39b
         7w79xMbuWKKaXEJFOTrrFYOteQUoXhK1CKT0lMXOXE2cjGMjWXrlyw+T+KbEALuoI4mW
         NFYDrQ5hys4wJG1BFKSzwbEj3pnx+Qf2SgjOPWOQJpsG7RiupscEHjrkYh61/5rsM4OC
         qAbstt2nu3fhVkuj6gG+R9yyAs1VMdx3lWiy65ZAG4Ty6LGHhlXsiYv/8Z4/8I3K+Zzp
         dVXrEvRBdMzqp8tMMw9zjCfa4R+3LEA6EoTkqjSsSpprFkQZa7rW7lHyt70BwkpBxWtQ
         p20w==
X-Gm-Message-State: AB4q+uEmvCpKyGfYf5rm3Ep3C6bqNh7kfm+PSuaUcYpffSdHKYR0NQnO
	WBYJaGRiDferGeu+JEda8vWaxgx2WOGnQMUeTmSJU0rUkudv0pmLkxnb
X-Gm-Gg: AZFdTZd2P2his3euGX5dBemWccBKOGB9CJ0i3hsRtnf8DjAPVsOjhEU/pK1UWmMP773
	BQKsKmqsuLcEDWmaSJDxYc2Es8vcYi+Y3MWUstrFOUCVqoV/R2YYOCUOSK6CqFaRUtDhlJwti9A
	H/Lw4PqVBF14Hgp7zIu8F+fO8Nq5FIyi4SgeWcuFtBWCnz0ZQTR0jd2tZ0AX6hGMmuSa3gpdXhw
	kFyiESsjzDGgVoMg1vqq80ZUSu1xs8r6Ve8ZO/U6FLvuPzghodrB5ixclASXAPUx+2fCyrFdjFg
	M+ChFvNpQMhkURntA3mNz2ArE9lgmMNiMw8sxlgVJZdkB/34RTVS6Wtcz1fBqXNNbIDAqsAwPIH
	wz+fd1koCGbcyiG4/mSPNuugwb02bwNx5jf81qE6LWzP/6srWwIFssM23oywVKQBL0US7xedhlz
	H/MYfwpO8yXtxZAl4BGVeYnPRAYdURqSYpyuHfjGIYVAAqy63AeLffRa7fmnSGwjFK9uyYIh/p0
	CUlQAXwjaMBliFON3zA7d9jI8iSkHpg4TwXIsitfYeM4C+NHaMT8A6E6EIuhKS7FOSW5xfXixKm
	7Jg0DiD4iObwlGCq8HjzfE2FE3n6qEbblNt3XD7WaNqKBA9bWOLfVAZxXeR9pFOFVABCuv+kFV1
	HYIK8HjK/XmsX
X-Received: by 2002:a05:701b:4519:10b0:1b6:1eb8:cba6 with SMTP id a92af1059eb24-1c9b8186a4bmr2128242c88.15.1797951943567;
        Tue, 22 Dec 2026 07:05:43 -0800 (PST)
Received: from [127.0.1.1] ([2405:201:201e:8863:a2d7:b784:59ee:593f])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm36320800c88.10.2026.12.22.07.05.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:05:43 -0800 (PST)
From: Viral Patel <viral8854@gmail.com>
Date: Tue, 22 Dec 2026 20:35:27 +0530
Subject: [PATCH] iio: magnetometer: tle493d: Wait for power-up after
 enabling vdd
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
Message-Id: <20261222-tle493d-vdd-delay-v1-1-9f5f9a13f7ea@gmail.com>
X-B4-Tracking: v=1; b=H4sIALaRKmsC/x3MwQpAQBCA4VfRnE3ZsQmvIodlBlNCu9pI3t3m+
 B3+/4EgXiVAmz3gJWrQfUsweQbj4rZZUDkZqKDKEBGeq9imZIzMyLK6G61rbF0M5VQbA6k7vEx
 6/c+uf98Pw6Jcb2MAAAA=
To: Viral Patel <viral8854@gmail.com>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797951940; l=1759;
 i=viral8854@gmail.com; s=20261014; h=from:subject:message-id;
 bh=KMtEa/Sem1tUXFRq7xgTwCwtQn7KRcY2gU3lyDVwMiM=;
 b=DuI3+g+jLfYbL1o6Jzulm1IGkBVD0L1XjdCju9kXq5zeE4CTvvPdsAzik/7eBwwM3kKYYWnCC
 1dpWshorxLAARlbY+1P7ZSyPVqz7UXjTL/UgU+1jj+gNk55KTzQc/aj
X-Developer-Key: i=viral8854@gmail.com; a=ed25519;
 pk=UC+UDB53t70pTK4wncXf3tfh0hsYMCqpxYnTaKX3MYA=

Wait tAPC (400 us max, per the datasheet) after enabling vdd so the
sensor is ready before it is reset.

Signed-off-by: Viral Patel <viral8854@gmail.com>
---
This applies on top of the testing branch, where the driver was added
in 22e29c7007ef ("iio: magnetometer: add Infineon TLE493D-W2B6 driver").
Jonathan, feel free to fold it into that commit instead.

Build-tested only (W=1, sparse), as my board is not available right
now. vdd is always on there, so it would not show the difference
anyway.

AI disclosure: Claude (via Claude Code) wrote the patch and the commit
message at my request. The delay is the datasheet's tAPC figure I
pointed to on the list, and I reviewed the change.
---
 drivers/iio/magnetometer/tle493d.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/iio/magnetometer/tle493d.c b/drivers/iio/magnetometer/tle493d.c
index 6d9765ec0559..b8954295ed59 100644
--- a/drivers/iio/magnetometer/tle493d.c
+++ b/drivers/iio/magnetometer/tle493d.c
@@ -91,6 +91,8 @@
 #define TLE493D_ADDR_REG	GENMASK(4, 0)
 
 #define TLE493D_RESET_DELAY_US	30
+/* tAPC in the datasheet: time until the sensor is available after power-up */
+#define TLE493D_POWER_UP_US	400
 /* A full range conversion takes about 175 us */
 #define TLE493D_CONV_US		175
 #define TLE493D_POLL_US		50
@@ -535,6 +537,8 @@ static int tle493d_probe(struct i2c_client *client)
 	if (ret)
 		return dev_err_probe(dev, ret, "failed to enable vdd regulator\n");
 
+	fsleep(TLE493D_POWER_UP_US);
+
 	tle493d_reset(data);
 
 	ret = tle493d_init(data, iicadr);

---
base-commit: 0531f18b3cf9074eba0455214951a50fda55ea2a
change-id: 20261222-tle493d-vdd-delay-4a9480b3f811

Best regards,
-- 
Viral Patel <viral8854@gmail.com>

