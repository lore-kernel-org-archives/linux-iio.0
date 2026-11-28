Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795891233;
	b=iP56xl9T+aHD3hgbeI7MteEjE1mcnuuQCo5X7rSVReLCUe/4BX0UEVwG+ZC3OTySxDxN
	 Xi+gBUBhC6OLM/7XfTLcYUiyxVnxTN8LZ/U90cLGveEJ+vtal8A7VG0mQzB+rbHT31rEs
	 pfrHjN3EiqcPuy/H4nGkhWJgl5xk0XnXKZoGOw7ZtmO4sMA+HfF2VxH3+BOzIOTug9Xli
	 5N4iKLDIZw4Inv4voYh2TTtyc60hVopc8jI6afpS4F+mPwuNpxSOuHHdVTvnEMK99pdh4
	 tgtg0PsfwNeDU76Rlx7N+87+SqSBYboflFiyUCKy1MFnar5TOIu2t4/3JlHOzT0pziQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795891233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=yazLn2IwSO1I7Bd4r2iTkdH1yEcCJj7EIhCVzGS/IpA=;
	b=JUXnCwFpybGQ8F3SeefA5BjwalTAENI+W4dCfSkUHrzCYr69vGP58O6JiuBkuLTiiL8T
	 LVnju2HKpax5qvMIOE0myuGMkEnBvfUvwMU+vOnkvGaqDvvd7iGcTLQYiOxKL7DXrMqpR
	 Brn9aiyTCHD1ap+rlbUMvNAp/aUXbGvpWPbeRZQrh8ikrLUPXSRW+xmsv4H89/jxQcq2A
	 7vTnvgKppomkdSU19Wx2c+4mzG0+h0F8hpq7AjqBfGrNqNn8clLvO/B1UN7lkbetTfx1n
	 hzxRVOrwkYYO8Du7sEz3jMnI1vciMLRQvMaKIqI05Wim9v08/apT7dLxxinXmIXUbHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nBwMPWIl;
	arc=none smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60C7C606A323
	for <linux-iio@vger.kernel.org>; Sat, 28 Nov 2026 18:40:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60C7C606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nBwMPWIl
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c10dc41270so9532258e87.2
        for <linux-iio@vger.kernel.org>; Sat, 28 Nov 2026 10:40:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795891232; x=1796496032; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yazLn2IwSO1I7Bd4r2iTkdH1yEcCJj7EIhCVzGS/IpA=;
        b=nBwMPWIlSTRiQHEH/cpDInnlrwTqjQSH4KUsMeY0mSTE4OePYeKbbo4dETsWji8hc4
         CW8ED/ktXKEmPp8SsmHo0W8CB6R18fj5bxs8SekQwg4qRoL6b/9ud46MWjYceGuDjnPf
         0ULyaCjFxeGWAtf//9DF4yEQyK/3jJX8Kd7HsuEF/HX8HqtbDDDRYSxbQ8fEw7788vVs
         6ywGSdKbiWPyaxXtb/Zw19OroM7jLMWJjnX5vPfUfSu/I6dagq32c2yJ/NG99h/QIyc6
         AzB1+2u5PUn1saI2ofn8Zf0quEMdcWPUjvbRWLj7yzcFaY0+/ysrhyr+0hcTi91sV2m/
         TIUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795891232; x=1796496032;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yazLn2IwSO1I7Bd4r2iTkdH1yEcCJj7EIhCVzGS/IpA=;
        b=MyUhW0LR0xU3IUkj//NpPi2v2hqFSBgZXX9NUJoKo5nvk+ITHYdRP2aaR64MNCyYdZ
         /k/V+hPt+C5dCfRIWEYsfIJ0LKRPT1erqk7x09h0asMkPx3LJVtfn6fGnGlcT58RLJWR
         FjrJrHeoZG0AEsDgrfpPme+9hFidkm87wBkj4vnof+5K2ufc3MbzLR+mFjHANY8Smlc/
         MP0O13DjM90ZiWv4Wa+HAc6DZ+SyO5KLJZGRbnew/wlzzzx8VyCkOcYc2LAEAUqr4Qhc
         q4J5MlWEsLTEgb0fagimBkf7UCp1+ZPCxmzh94szo08GbWAMCGn5+iz6/ZpbRxZHJ4Sp
         lLSg==
X-Forwarded-Encrypted: i=1; AL+hErGIseJXP8eVQBkTN0ajtvHlDcccK1mF33OCh9PzuqKseVri+Wg32MS6CUyKYUbwSWgyMZTnzH8QUTU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ddjBA+VW5Dh50DGBUNyMliTnl9pB6r7Wn/4tt5dVdIEohdKNi
	C+rqSAdVmTo2NgCXAXyUBhtM6XRDJukyBJdegrH6Kx5/vRGTfc6RZxKh
X-Gm-Gg: AZFdTZcIo3VTZHk62xT2pPAUnGvnPgFYaJTPEKns+01C5MXAKrDbe/7gdS59hP4ApZz
	pZ230HPNGntPCu64rYD8meFFZKHi3lBfSXXk6uZvjvKXB4/hzv8yqRlNu/iPNHBnY229q7xPJRk
	mDhRiW/aQXYkrVEudBM//9TrkrrxqogLnaDZj/z9D4//DirX02nPkUxaXh46uyUEyRBoCJw2ULB
	hGL5BR/3LbqDtE+VztegRxYWp4aJFTqjRmQvPWd5nnm0DZ5Ck3Kgf0T99QRIngooKkUVYuIrV/6
	GB7/PVs3BSdePrtEyt+7gTsF8Hyz/kERhfJV2J2yL5tJ8UPBLOxX6YV9DgP4VHY6xixgVOn/RaM
	f68RVM0ZmaJRTaPXA/qSKgutJM3ZPm4xqdUG+77S5EleoHgW1aJGe7mh2kvsOTaJSedSa2s53yV
	3LwxvHWhoLOI26cB+GgdSCVFC8fdU+m9mveZ6kznLUYxP1Mj0LyJ1sNhd2/f0GwA8+Je5y5Zizw
	Tw3E7d3qJCdiQyDo7IcWxmdsHMgpV+eqqSnyBPWaMjGY22Tfgp3fmZPqEJ8HGNFcAukqp8KJuqM
	EooVI6CZo86RcE3hakm+tgsqNg3UwuhoLGhkQHDUKTP3jPuRMoi8a5warfYUgLJDgHWeXlsiykH
	6Qmh5DNp3K42VZccKmHV5RsFPdDn0CLz7iMriFA==
X-Received: by 2002:a05:6512:1315:b0:5c1:5b62:8bc8 with SMTP id 2adb3069b0e04-5c1bc7daf87mr8850566e87.35.1795891231523;
        Sat, 28 Nov 2026 10:40:31 -0800 (PST)
Received: from yantra.. (nekmmqv0jakeqhog8zq-1.v6.elisa-laajakaista.fi. [2001:99a:d7d:c300:c335:912f:e4f2:ad86])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bcff8bc8sm7007006e87.20.2026.11.28.10.40.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 10:40:31 -0800 (PST)
From: Rupesh Majhi <zoone.rupert@gmail.com>
To: Andy Shevchenko <andy@kernel.org>,
	Antoniu Miclaus <antoniu.miclaus@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Eddie James <eajames@linux.ibm.com>,
	Jonathan Cameron <jic23@kernel.org>,
	Lucas Stankus <lucas.p.stankus@gmail.com>,
	Marcelo Schmitt <marcelo.schmitt@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Petre Rodan <petre.rodan@subdimension.ro>
Cc: linux@analog.com,
	linux-iio@vger.kernel.org,
	Rupesh Majhi <zoone.rupert@gmail.com>
Subject: [PATCH v2 4/6] iio: accel: bma220: use iio_debugfs_reg_access_regmap()
Date: Sat, 28 Nov 2026 20:40:23 +0200
Message-ID: <20261128184025.87548-5-zoone.rupert@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261128184025.87548-1-zoone.rupert@gmail.com>
References: <20261128184025.87548-1-zoone.rupert@gmail.com>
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

The debugfs callback only reads or writes the regmap of the parent
device, which is what the core helper does.

Reviewed-by: Nuno Sá <nuno.sa@analog.com>
Tested-by: Petre Rodan <petre.rodan@subdimension.ro>
Signed-off-by: Rupesh Majhi <zoone.rupert@gmail.com>
---
 drivers/iio/accel/bma220_core.c | 12 +-----------
 1 file changed, 1 insertion(+), 11 deletions(-)

diff --git a/drivers/iio/accel/bma220_core.c b/drivers/iio/accel/bma220_core.c
index 23eff578158c..d2f21c0ab491 100644
--- a/drivers/iio/accel/bma220_core.c
+++ b/drivers/iio/accel/bma220_core.c
@@ -369,21 +369,11 @@ static int bma220_read_avail(struct iio_dev *indio_dev,
 	}
 }
 
-static int bma220_reg_access(struct iio_dev *indio_dev, unsigned int reg,
-			     unsigned int writeval, unsigned int *readval)
-{
-	struct bma220_data *data = iio_priv(indio_dev);
-
-	if (readval)
-		return regmap_read(data->regmap, reg, readval);
-	return regmap_write(data->regmap, reg, writeval);
-}
-
 static const struct iio_info bma220_info = {
 	.read_raw		= bma220_read_raw,
 	.write_raw		= bma220_write_raw,
 	.read_avail		= bma220_read_avail,
-	.debugfs_reg_access	= &bma220_reg_access,
+	.debugfs_reg_access	= iio_debugfs_reg_access_regmap,
 };
 
 static int bma220_reset(struct bma220_data *data, bool up)
-- 
2.43.0

