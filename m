Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069260;
	b=bqk/4rNU+rrnmDj5vU2+tLJg287mtiCxAeL9n7eK4Jm6+N9UUu0bI7jMc4L0Q/2fZXUv
	 watCcvuqvvqQlMAGhdQ2sb18ZhXHEWtrzJUhzFCOMNGNWjN4YPpr/FEmBhiGaEycVal5o
	 G4LLIlOj7t5Tlsh97RYH312SZKKs2GHYxIGpj9NnlcX+g3x8qpmmNkxZ5AFGRLBT1GFDD
	 v9S3bGcNl7RaVfhGgiCDnNldspJGMtTm65H49GvzW7ZkrVznkwaIonUDY7J2+H+NVGxSQ
	 TJ8/9x9AIFlP334i//FZepTGwTN+PCB3PG4brCmkr4Becd8WZXFzV4j2Ru7ZOosMWzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/qymGwMDcwN4SW+cdpK/5kWTrR0/t7YBGd3a86L+Buc=;
	b=kPjkziwtHL2D/3kuQ7xtlrFysdZpZtW18/woP0V6mx8ia6Pwsy8ba09/sGqI3y/CU7tD
	 lHVCtMRqDp3CxXcWsFK+7+dOoUg92QV1Ea3knFovFaLRqpQ9+Xs7pkVRGlcMWqPnw/I/L
	 S5Bzl+WMBYqe2K60Ot91NuG7wR/ZcBahr7bxZNzWbPPq55cKZwf6NXvWVUDeWya/cxvYp
	 edq7RAKaItVxkEkLdufTubz1b9hMTL0QFmJdoGf2gOwkiU103H6CPskGdEUGfrSq45ZKt
	 W+YLJ8IC3cQpVotfC1CZQPbu0gOHYwRhZfM53/Nf8iR+z+pz9oYak8p4Mte5qQIoL4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MI4I9SwN;
	arc=none smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71900606A32C
	for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 09:54:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71900606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MI4I9SwN
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5be3cff0f6cso1552982e87.0
        for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 01:54:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069259; x=1797674059; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/qymGwMDcwN4SW+cdpK/5kWTrR0/t7YBGd3a86L+Buc=;
        b=MI4I9SwNTa9om4KumDknikTRDrNpCiBqlDuuYNRLF6djyBpOqN9sNOFAVsv6oA54jy
         ydKT84B4I6xck0z4JhAoDA49mPCYoEZECxhX+e1zR6i80mLHiKDBUeBxg3L2j2WGbyvl
         0U0w4TT71PB4XeCU0e8ioZG5K+ACA+e5Yd5soc1hd/gxPknFMSsXCL7SlQOIZxF95gRE
         UKWMhNcOlO+uSILbBSMnUlF83/dpNJSIB/TAw6dM2hPSsHj7UccPVU/aI3poWg7lEtku
         6jSpwowS22l8kt7OPhkP1skgCHEVpzXrQvuym2iwCep9jnlCS3uNEdrtH0sIeCZqjYu8
         /GWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069259; x=1797674059;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/qymGwMDcwN4SW+cdpK/5kWTrR0/t7YBGd3a86L+Buc=;
        b=oeYGe02i6AKZbNS8Foh2Vu9LeRiaxz1xMDVovhLIPAIu8pwjIi2fJIUZbeNCXarL73
         N8BJRnK8HrmTEWAY/ZF/WtJCRyLf1LssXI17xJKje0ctv2lPAYroKj3BpQVzQ+tyzQBJ
         MndJ2b/20glgEiGIYxJbrwGmC1itfZ3h7OYfqslIiC85VPyOEM5AL94bx21B7zxHQr8n
         BkNRqbaBBapkodVPw9W6YVgMTbO26V8kH72pPm20EZaWiD9mBFd2ALos3vilJjlOcj3F
         ih0ITLofiblh7ld3OWU6NOWWNx0mNCHwn/IBlZcix6l2a49ow6OAtAQZhu1KeXRQaA1l
         DhlA==
X-Forwarded-Encrypted: i=1; AL+hErFGeeNUEM+dE6+6e4m8Asgl8EVLefIzZi2tvj/lRFOLJPXto6DEge2HqPj9PatGIZXUq9BLv6lxzhA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpwrjzMWtZPtrio3GXCpsH9h6zK9M5u7cCa2wr0li4Upt2NB+K
	kzPII09oDPbR+k9EV0ZLIL6daDIrtCMCfTwkS4n0ZLit4csQigzdwUDe
X-Gm-Gg: AZFdTZdBIuYJatFroR00zl51vBXiCYmTHqkTQFd1CBOi5twrK8XXPh3eCma2mooqLSo
	6K2JGxcpRN6AJkjw6BCPiMc9Lwfxq5N7k9v9ZUcXfw6Ez8BVT2sTXdf97PkJr6QsvfLwk6p9qQE
	forfnrgJrGU6mXDRZ7YZA3w9nWpnMAsa73d607JLtWD68m/U+AMrvtePuVSlnu+yYUhjZtuhrT2
	VqvU5NGJS3Seng8xYU+vjBbpn8Z/DRCVbZzODCnuu2fzxL+rC8LQPloSwJ9gH8oJD6XWxjIM+w3
	ipuYbJwt9tEmQxtcLVUxUBjXDR/xhJ95gPRNlgM+8LpJ3G8vnUtVQMmpGDet4T3MkFPEq/e8RXi
	4PnRg33Q9T6zlnSAsDzRcghXElgQz+WRBEClfUGjWjKGzRen1Iy8GxV+WynW2/EbdZ2YW38ffoz
	Mzx5ZSc0BjVK6oTAXOcCFMR1idWqtnmtLHDITLfgsITdlAuIIZGVtXcLDEcugFK6A8xkXG4ah88
	hpdyqLwoBCHO7M+pQLZlaGadSVi7GIjhLQI+ci3JsMHiulXy0bjgKjbgMAhZX3UBf9SP6ADJUoL
	DzvCLxizvgXdSQsRB9gTgRb/RqAFMkTDtQ3KdVn3iW/jOmMGbnD+AnXYMq9Tes64CX8tlbn4UGn
	3zmhrv+o2PpLoSB01lGx3dflkZB4kI7dFyY0zaLo=
X-Received: by 2002:a05:6512:3d1d:b0:5c3:abc3:305f with SMTP id 2adb3069b0e04-5c5183601b1mr142888e87.9.1797069258635;
        Sat, 12 Dec 2026 01:54:18 -0800 (PST)
Received: from yantra.. (91-159-24-23.elisa-laajakaista.fi. [91.159.24.23])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51b010f03sm1500e87.81.2026.12.12.01.54.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 01:54:18 -0800 (PST)
From: Rupesh Majhi <zoone.rupert@gmail.com>
To: Andy Shevchenko <andy@kernel.org>,
	Antoniu Miclaus <antoniu.miclaus@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Eddie James <eajames@linux.ibm.com>,
	Jonathan Cameron <jic23@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Lucas Stankus <lucas.p.stankus@gmail.com>,
	Marcelo Schmitt <marcelo.schmitt@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Petre Rodan <petre.rodan@subdimension.ro>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>
Cc: linux@analog.com,
	linux-doc@vger.kernel.org,
	linux-iio@vger.kernel.org,
	Rupesh Majhi <zoone.rupert@gmail.com>,
	Andy Shevchenko <andriy.shevchenko@intel.com>
Subject: [PATCH v5 8/8] iio: pressure: dps310: add debugfs register access
Date: Sat, 12 Dec 2026 11:54:08 +0200
Message-ID: <20261212095408.134360-9-zoone.rupert@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212095408.134360-1-zoone.rupert@gmail.com>
References: <20261212095408.134360-1-zoone.rupert@gmail.com>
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

Expose the registers through direct_reg_access with the core regmap
helper, so the configuration and status registers can be looked at
through the driver's regmap instead of around it on the bus.

The access is not serialised with the driver beyond the regmap lock.
Reading INT_STS or a result register clears what the driver waits for,
as it would on the bus.

Reviewed-by: Nuno Sá <nuno.sa@analog.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Rupesh Majhi <zoone.rupert@gmail.com>
---
 drivers/iio/pressure/dps310.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/iio/pressure/dps310.c b/drivers/iio/pressure/dps310.c
index 52d26413b3f3..0fb96152e55c 100644
--- a/drivers/iio/pressure/dps310.c
+++ b/drivers/iio/pressure/dps310.c
@@ -1560,6 +1560,7 @@ static const struct iio_info dps310_info = {
 	.write_raw = dps310_write_raw,
 	.hwfifo_set_watermark = dps310_hwfifo_set_watermark,
 	.hwfifo_flush_to_buffer = dps310_hwfifo_flush,
+	.debugfs_reg_access = iio_access_debugfs_regmap_reg,
 };
 
 static int dps310_probe(struct i2c_client *client)
-- 
2.43.0

