Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798661420;
	b=1I+kvaaoGQeoCFYwqKkg8MzI950pNEagjJXgIf/+CjWBHBPw+PpA1L4LmmQtcyCZZwJg
	 dK6v0ch0UH4LwbdhVE7Ig4Z7+gJLlp0AtFEfSW6y6kOWNDc3QKQ5KaC18BUvlxXPCJE+F
	 B5v1BCetFx+R0ceaUZj1qM57KucjfOzV0wJq9dn2gIuqGPPQCd0NHbm6L2IlV54AKNiIK
	 47SM4c/jgEqzLeWpIE3BGPNtMsYAvT26JNwDGGFGWFg79yhCI1LkyM70/FmEHgGBtjMJy
	 MBcE105xgM9mLh2MGMNOSTx8SFKZsL22TDgba8B+eHxswoariiSBawr5475ajGxol+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798661420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=m/ck+SSRexQnox6Sr4ummB2qjvVtsWW0IPAcJaS+arQ=;
	b=nPWe/9g19+plKPVPw3z43+P/qSJH2oxKmNn2uxi37DYSI0qfOewBpZH8sQDQdy6YVg/h
	 FW1fEVD515NNzJY4mZZgSJ5aO4tV6VKabc7EkD/UVqCBzhprw/y1pcPXeShDJFC9m1yj6
	 5lNIOYMMZdDKG0BLHI/MtdC7jNP1o7kZ4lSf3m1o10z3L3q8hndqfV36W/V6lz31AFkpZ
	 Lx0HhY79Uuc3a1YVv98Qfa2sv2MtcCiKeBXUJDacwe88vbz6j7SR6JZPEO6fFhmYMMcUL
	 8tv71JLKNNroMjcUPBJDkTKBI2J/P7uCugLqE9BgWC24z4J/FI76coiYDkiPDeo9zgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="J/xJX/NC";
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06A7E606A31F
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 20:10:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06A7E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J/xJX/NC
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4f10ba7c9beso5463546f8f.0
        for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 12:10:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798661418; x=1799266218; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=m/ck+SSRexQnox6Sr4ummB2qjvVtsWW0IPAcJaS+arQ=;
        b=J/xJX/NCzAN/+69zYBj9v/25aVGyneobyS8gokF48fBxslgwfJLH59gJnEGewcUnRp
         dqG/NPXZtY7Q4pdkemXuwdYUmUjAd2y7KKIZKPLDgMQeX14QAdOgUEbRXOPqs6LZFrHe
         aEd0x1CSoANoynp2LJCY6MxbiHiOxZpuQ4+WmJjSsevsDrcm2wsSgVYoICIMy80uOb2+
         tde3LzPGvovbzjhy9Ium3RruU1yqbBu4nY7ivCDcst03SIE/41Bbs7J45TkJjg+oBAs2
         0bvHP5QMhl4MF2yAehnzdPtcgKZd++Akdha1POFbEARqXAt53i7q12qIOjz26xrTdFFz
         6i5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798661418; x=1799266218;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m/ck+SSRexQnox6Sr4ummB2qjvVtsWW0IPAcJaS+arQ=;
        b=BdHNi1qIHxs8YNReexRFdVv5eEaY+A9eWVJp/TufPs0vR0wFKcGrIFK5s3lQ44oKzV
         SwbKPOAugeoNMIu8u6OMeV7rKsYW5kpa6FA5vMLkYatwBgXYkx0UMryJwa2wZqLa6a4B
         qw4ewBDhrsOwCbxcfbiaUbNkH/QiDEzKcpqCCeI5eXXde26YWKbcs1ArlSmxrvFT/NSy
         aBi5xLOf6mtpwK3wA8tX66//mRSuEWVgSDEa7GSktExAZ3pw4tPDxcN1qObD2rrSsX8c
         UdKqxvnlpZqLL58R9pbpwWmVZWKxUCoK9AFYWPzS4irk0SU694YJg7UieLooznojpIfS
         SoUw==
X-Forwarded-Encrypted: i=1; AL+hErF4wkDJul3URa73RUZt0ogyuwTlSVGhg5fOYNzqDjPAzT3ujiFDSm/kq1iJKmF+orFZrT9YZikPLS4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFP9kCSugRvVlWZu1jNbnzCx3qVW8jg99IVHE5y7Crrh75E6qEA
	W0IGyjIq7rXK1k/3dFPDZjVp4+qJpASjEkVcM9QDwtNIYm6m2rZXfSVDSbf7veOMG1L/bw==
X-Gm-Gg: AZFdTZfxLE68HT0F2t9JVp0UG0z2ak3YmVWpu3Fq0vWPbmOjvD9QLOvcD4hQuMBxJUA
	aLd82p/vcEDZCql+mL9hItAk22GF8AswxKG2xvEUh+C2eyeB40D8Z4hLcnvYmhumcqb0Un6sEft
	Bs8SwuEwZIWOD7YXtIuui6vPsl1KnVPwKbl/2svCPpd6o/f7xCZDCT4bWHRnIWzwpzyiYDIDTu8
	x94/LWigDgBcbwbSl/zuYHw189HHD+il1wK5qoNdVmzqj9aBLReVaLBrnvyIdJoHjAO4iTkhyOG
	70aTkF62zkKite5qFT8l1mFiTaZO720QwOBXDIQZXubtZ9mJRlQwgX1Laihlakvp/gnjrvsw9tk
	zjNWd/4Dr7sMcVwlsXd4eKEP9O4nCgOSx56I1Ku25KqAwfzbX852BWGBzdgQ19+DlQ8LSTqSbN8
	19qXqDXfMD5jVWtyMDey7tivD443zfMhUJFgHeVQXe6kNY00zVOPgUyBY3gffg6zT8Vbvhl3EoF
	jV/n77AycgEFK+19TOqaewfI7HZ/IwB9loC9t7Htalhp+TC2/0LDlJMXRrzbRjspfbyMIoU7ym5
	i2ZSUOxzfnd8gPHA0gDX2gZHxx2fMtv135em/unur/9G4PqyzwHOKVtXKAPa/Ud73j9f
X-Received: by 2002:a05:6000:290a:b0:4e4:7bb0:8ffe with SMTP id ffacd0b85a97d-4effee7c909mr45379877f8f.12.1798661418420;
        Wed, 30 Dec 2026 12:10:18 -0800 (PST)
Received: from bayram ([151.250.255.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0bcc1ee7bsm55476317f8f.8.2026.12.30.12.10.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 12:10:18 -0800 (PST)
From: =?UTF-8?q?Bayram=20G=C3=B6k?= <bayramgokdev@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rui Miguel Silva <rmfrfs@gmail.com>,
	linux-iio@vger.kernel.org
Subject: [PATCH 3/6] iio: imu: fxos8700: Report the accelerometer scale in m/s^2
Date: Wed, 30 Dec 2026 23:10:08 +0300
Message-ID: <20261230201012.1070-4-bayramgokdev@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <20261230201012.1070-1-bayramgokdev@gmail.com>
References: <20261230201012.1070-1-bayramgokdev@gmail.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The IIO ABI defines the unit of in_accel_*_raw after applying the scale
as m/s^2. The driver reports g instead, so a device at rest reads about
1 rather than 9.8.

Convert the scales, which are 0.244, 0.488 and 0.976 mg/LSB in the data
sheet, to m/s^2.

This changes the values user space reads from and writes to
in_accel_scale.

The problem was found, the fix written and the checks done with the
assistance of the AI coding assistant Claude Opus 5.6 (Anthropic, model
claude-opus-5-6), operating as Claude Code under developer supervision
and review. The values were checked against the data sheet. Build tested
only, no hardware was available.

Fixes: 84e5ddd5c46e ("iio: imu: Add support for the FXOS8700 IMU")
Signed-off-by: Bayram Gök <bayramgokdev@gmail.com>
---
 drivers/iio/imu/fxos8700_core.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/iio/imu/fxos8700_core.c b/drivers/iio/imu/fxos8700_core.c
index 9d2eb6fba..6cf8a9c28 100644
--- a/drivers/iio/imu/fxos8700_core.c
+++ b/drivers/iio/imu/fxos8700_core.c
@@ -282,10 +282,11 @@ struct fxos8700_odr {
 	int uodr;
 };
 
+/* 0.244, 0.488 and 0.976 mg/LSB, converted to m/s^2 */
 static const struct fxos8700_scale fxos8700_accel_scale[] = {
-	{ MODE_2G, 244},
-	{ MODE_4G, 488},
-	{ MODE_8G, 976},
+	{ MODE_2G, 2394},
+	{ MODE_4G, 4788},
+	{ MODE_8G, 9577},
 };
 
 /*
@@ -586,7 +587,7 @@ static IIO_CONST_ATTR(in_accel_sampling_frequency_available,
 		      "1.5625 6.25 12.5 50 100 200 400 800");
 static IIO_CONST_ATTR(in_magn_sampling_frequency_available,
 		      "1.5625 6.25 12.5 50 100 200 400 800");
-static IIO_CONST_ATTR(in_accel_scale_available, "0.000244 0.000488 0.000976");
+static IIO_CONST_ATTR(in_accel_scale_available, "0.002394 0.004788 0.009577");
 static IIO_CONST_ATTR(in_magn_scale_available, "0.001000");
 
 static struct attribute *fxos8700_attrs[] = {
-- 
2.43.0

