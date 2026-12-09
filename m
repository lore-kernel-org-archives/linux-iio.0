Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819361;
	b=u/x5XNovLVoUkFpR0XP+OVyjnbkB02zz6sVYo7DS38Y0VORXKL3plQwxiFGwrpb5YncN
	 BpYQqUoRoLFmQt9Tzgr3dKpvM4TEC/7jN3/0A7d8OIOK4i5/TNYAM+m9Xbc8BB0s3sPjV
	 z1HhFXP0z+L739R75W5nVPnAo5MgHc/VFggha+Jac1sLFQ3BKrElGbuWLVau4Rmz5Q7OP
	 MJvvNcao0OWN+O0K26kKLZbmoomItpCJnKraJrkuvMxmhEMJpGhaOwwtMb5UONu7H7Qie
	 ZUpULoPgi+yY5JNpeIAkVDHGL4LUy0Z1cjS2s+c/cnw2jyKQu0GDWpGeRViNRQB7jvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819361;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VmEBXoTTEuvqsyBJwV8KLUlUE/GerdP36/Ucr0jt1Zk=;
	b=OP4FaeZ3YDS0YWSGazaW3AdXfPPIOd1T7LmSwAp825JGDdi6uWZUTnZShB8AQvmRLi31
	 s7pKqd9MbSdH+pXQgB2LDnDXDUW5hroG6rHvvh2VlIp7H10OjB4nfvhQAreDP/hwN/zrP
	 UlYPK7cSohKPVdPeoR9k0jlduELalwK7PHs5iy/l2YY6ve5OiZV+XXneLHOzhNpR2OLSn
	 Z62YvGB/GgZaK1BPvjtLKZMX26OPOiJk4n+yeWcb1SDgR1h2rh1QTBQ8QboaHtT1dCG5g
	 Aad/aiSF47JGBX96v05795w3sG07XO/zqUZCaAxKIUFqGXI+oaeDLZYRkfuOKvV70jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xD1HG/J5";
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CAE7606A32D
	for <linux-iio@vger.kernel.org>; Wed,  9 Dec 2026 12:29:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CAE7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xD1HG/J5
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-387486ad5abso1632802eec.0
        for <linux-iio@vger.kernel.org>; Wed, 09 Dec 2026 04:29:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796819361; x=1797424161; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VmEBXoTTEuvqsyBJwV8KLUlUE/GerdP36/Ucr0jt1Zk=;
        b=xD1HG/J5GZ8WHRLFWq5ZXkimLkZkBf/bE6w2ZRyipT6NPlBsqZGbhzzEb5tBIxSko1
         QN0L41U2G9IwdcgnLOifKlYtpedBL/3/Am4X2V/1gFOa3GAr/CxZus8xSpaX/c/qkXQf
         Yw2KN0OOKVQsR44pR/EO1N0Tcd4LxFmnAWsy7nXVk7ofEn2vmRV4Sax+zz7Rb6gu1Dy8
         2gWYkU6rixL3hR93Gl1TH+IGoYqR6nryxNEUJ8EemXTMc9jir5QMWgneNQ9Yr1MtcPA3
         Siel+IOcFjPrPZHOHVLNi20Q/7L33Dk92Wf7vfQm4ncj0wa4LnW9f3O2l38qtG7WYsOa
         k55Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796819361; x=1797424161;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VmEBXoTTEuvqsyBJwV8KLUlUE/GerdP36/Ucr0jt1Zk=;
        b=eS5mMeaJZlBTAXfiywmaleyJ13xo1m3za9E7UhAsBDebcC/+DojbIgjhIZEAQZlg4J
         ZRcGH18ui0V5J0RnDTJIN5TiMGwTf+FTBeCg77QHsjjiVO4VTnTTPJhmXaYJMS+izyXv
         aaR61R8JSxqVc3XCveOKZtkyPdFAweNFcCsAw+mocSW//jU+YgazjEQItorwAhP7VFXZ
         NDfLv7YOwWydJwZjSWjv8IFVemEgCGb844Zgv+uOEUXjouMGvSqmn4z65zEBs/Itmxhj
         9vOK98ZGJF5Dr6M3c3pjLorwNm0YBWlMOPJcYWoFbJzsOAt8eNXovJq3eDOHgd082mWO
         hXUQ==
X-Forwarded-Encrypted: i=1; AL+hErGTcHlLTMGEvpfGtnxEvaGCf1w6gGmYYQvSpolbTDX8oYFIu21hgapU6bQPCQDH1WiExdVlaWw2ROs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTa2bPibpoEJ6dlrvZFwZGNPlA3ScvFCm9Y6yE4NdVY0UMltot
	6uiT/c4WJooEw47M/BZQl9oIyxP8pRysaKC+8JHplj6u2wDlapzh6Rri
X-Gm-Gg: AZFdTZcvkba7tmbm0P9FTquzZ2Frf6MLmYNG+Pd2IMj+EXdjApP8jgeVG3FVyqVLGZC
	snYovTP9v2N1y0KdkZBy7oEbpR/5cAhzIf1sMzA7JBvg26V1f/9CfooD6Ij1Ddes0wuEug9nIX6
	vRGQpDgG6nkQQo2CZSHmtBIfrGN1YXYMT5UvAznpv5JVM0ylv6FNnBZQLVY00ZkzXIiAhhB66Cb
	G2i4MgIzvPnOh+gYwCRgfME9Gf7IJ6CR48nHCH0MK4Ogw20VRUyPFuJSfOEhMBhjtqs358U/nwh
	NjM1WgVvC8va28CJgwB4AnxiEmalpAjSTmxBIpg2eOsQ9lgE1bvsB9q6lrM3UjtzgDfpVQYix4i
	LVvPwozeinPtcuBBy1Z/HEPNHsjhj1tt9NxRaywXv8l053njRmLhpEiJxaelDCaIja+bzjn9Cz1
	JtxWMtF0MBFR0tvaeSXdhT8iPdl547FzbBSk0j4u6zQzfqZKVVc3M+JtrEyBrzeVwmls22uCXpU
	yAGS3CEcIC2Mrb2My872mD9z9HKazLJasbpbDuh5ny+Qg0EBX5TQUItLN4nD5AMOoY5KIX/Y4ym
	2gWXne2lbd8k+hx7DrD5gpo9/y1ksXgBDkrF8T6cKolx/Yjoh4AbOzJC3J/8PzujOl4UG0I=
X-Received: by 2002:a05:7301:348f:b0:387:47d9:aa0e with SMTP id 5a478bee46e88-389bc5d9c59mr2607424eec.31.1796819360520;
        Wed, 09 Dec 2026 04:29:20 -0800 (PST)
Received: from localhost ([2401:4900:1c6f:9276:7ac0:1dad:83db:ca84])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becad15fsm8806498eec.2.2026.12.09.04.29.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:29:20 -0800 (PST)
From: Punnay Sharma <punnaysharma805@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Michael Hennerich <Michael.Hennerich@analog.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-iio@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux@analog.com,
	Marcelo Schmitt <marcelo.schmitt1@gmail.com>,
	Punnay Sharma <punnaysharma805@gmail.com>
Subject: [PATCH v3 1/6] staging: iio: impedance-analyzer: ad5933: fix swapped real and imag data
Date: Wed,  9 Dec 2026 17:58:56 +0530
Message-ID: <20261209122901.168754-2-punnaysharma805@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209122901.168754-1-punnaysharma805@gmail.com>
References: <20261209122901.168754-1-punnaysharma805@gmail.com>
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

Fix inverted choice between REAL and IMAG when reading channels.
REAL has scan index 0, IMAG scan index 1, but the code assumes they
are the other way around.

Fixes: 32b5eecab0f2 ("staging:iio: Switch the channel masks to bitmaps so as to allow for more channels.")
Cc: stable@vger.kernel.org
Signed-off-by: Punnay Sharma <punnaysharma805@gmail.com>
---

Notes:
    v3: shorter commit message, mostly Jonathan's wording. Code unchanged.
    
    Tested in a virtme-ng VM with i2c-stub. I have no AD5933 hardware, so
    there is no real sweep and no real ADC data here. The stub holds 0x1234
    in REAL_DATA and 0x5678 in IMAG_DATA.
    
    Before: with only real enabled, the sample is 0x5678. With only imag
    enabled, it is 0x1234.
    
    After: only real gives 0x1234, and only imag gives 0x5678. Both enabled
    gives 0x1234 0x5678, before and after.

 drivers/staging/iio/impedance-analyzer/ad5933.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/staging/iio/impedance-analyzer/ad5933.c b/drivers/staging/iio/impedance-analyzer/ad5933.c
index 51d73c5ab9a1..bd85cb37ca4b 100644
--- a/drivers/staging/iio/impedance-analyzer/ad5933.c
+++ b/drivers/staging/iio/impedance-analyzer/ad5933.c
@@ -624,7 +624,7 @@ static void ad5933_work(struct work_struct *work)
 		int scan_count = bitmap_weight(indio_dev->active_scan_mask,
 					       iio_get_masklength(indio_dev));
 		ret = ad5933_i2c_read(st->client,
-				      test_bit(1, indio_dev->active_scan_mask) ?
+				      test_bit(0, indio_dev->active_scan_mask) ?
 				      AD5933_REG_REAL_DATA : AD5933_REG_IMAG_DATA,
 				      scan_count * 2, (u8 *)buf);
 		if (ret)
-- 
2.56.1

