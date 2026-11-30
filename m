Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796056247;
	b=J/1avDV9phuvGqot/FkwY8Wq1+0Y/pCa/9RjxaCijqA9lAc8ERsTr22MkVrj4OSqj8Dq
	 1gC5vqBXM1/KiMTwoyWPJu+a83V2DodiyaAgPuBWtxylLFRBwrFBRmVxxrknuNVMqeKlv
	 7SqYgRh46wRHasXpDmaJFrkaoDcRLj+z6lCP6gIRmZQis+XqI1LLEkXn3TPtPMooWkoYJ
	 KSlpVklF3OibwK+mGkYxhY4yaJbaA/3RtRBJWsowov3WBmH9KyYf2W9SbhIFR9dOo10Aa
	 oBtA3ntonwuxV4GoGu4fpJV7WHjPVpYZmgg3rnSF0KTEO2DpiCSfljbgSH7v4Hbrnzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796056247;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=pDNpfs5Q54IdLyjA8RlT0A6hFYHdgbi95ge4+qxF6Sg=;
	b=lfaDRc3qll61hG9daWGdk0jGM47YOoAn2pwMbW2BnAZPisbL9dOzky1YVjD/21E4bdXi
	 NtNBuUGCLFUzAjt17Yj8+el7Qy0HMBm7eT93rCOAY5zaEbj4CcPVWdFxZuWPLloYm9Ka2
	 rdokyZB1avO0UdZ1JeYFqJQdmwvHQCkf4kbIBk9A0XmsfrHDeLmanvbLvGGr68XtPsgYW
	 n356GcGI1OvDzBnk/C0XiIcGvOE/1zeE49Rg80yF3URfClYjTGSPGKBu2flPnUZXOsBTs
	 kY1Z+rReOJNsZR/o+AE8KpU7xtF8vM9fsqCGRpvr/BIWwm/6aKmETjYZ9p6zegcbd8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AE+cmXLB;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECA31606A695
	for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 16:30:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECA31606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AE+cmXLB
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4b467581b98so100174475e9.0
        for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 08:30:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796056245; x=1796661045; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pDNpfs5Q54IdLyjA8RlT0A6hFYHdgbi95ge4+qxF6Sg=;
        b=AE+cmXLB8wtIR1A2X5yL398UHAug3ggXt4cbgpYFDwHmk4wXYu76p/FVps38CBtcAH
         oEwto172ykWwROOqF7fX3ut09NJyD39bZ8tP2hP9Lultza1/okdyPXTUy7ftNlB+6Lih
         yy5PwdGffUuQovDYnH4x5ObcBqiZ6tP7o4kkp6nzGa7BWsqjgp1jj9KiL6sRrkscwFfO
         +ebNEATr53Zh+w/maegK2dmlMe8b7m2JWJcb+iwT6pBMo/ZmYqhl6b4JciC2JsJewWx6
         8x+hmIZHqjeGh+IDAhidCia7o5Z/5OY2zL3e5KQJKoO+F8JshB+HqocLhrCRXdgcxeDD
         wT1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796056245; x=1796661045;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pDNpfs5Q54IdLyjA8RlT0A6hFYHdgbi95ge4+qxF6Sg=;
        b=PXC3LhnHMj3BbFfAbU7tCV5FMbdlyRzLLqXS6sWcn7L1ao43zuK1xlaQgTunkgoC/i
         giI4WYBANLzlbxzkVFzG0o5tO69F2B3l3PtgzOu9sIb5wPhnh9RXgdY9ke4UO8TgRiqT
         nEy5P/bVMCEL3v11GjPXXY0RtmWWD7cQVTFbQ6tCP1FT+x0yN7kVrYReNTjOu5I2hxp6
         MztW3Z7OiJLszQtOWFWH03qsR95P+z6uZeDyXa/Gm5HlGPxBIZwTukosfyjmpjUzZ4jN
         slQK0GFK0OqYzwmwhV+7HzRD2EsR0nJOYQsFHTKgzdr1WIZO4Zpwb6quFVDqrQzry8HS
         znJA==
X-Forwarded-Encrypted: i=1; AL+hErF5cC0jaRYbzWjyvMPqS+oEEQ4qyffsxleT3NnWa2aCIIfl8WMdv27/jxy6AkBG19Z1sZLEhSgPwAE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9X9XGK1uZ3jyNZbelO81VgLhYTFJexLhgG4oZear3LTup32PFJ
	QK9B3LzKXjCx8mjpU7mQ70GaJ5bHwahxPZEJqE5BxM7sB8vr+1L71IU+xXZLEe87WgA=
X-Gm-Gg: AZFdTZdltt1lb1nr6eQduxD4EWvRnJcyEfRxOIfr02srZbUBo2SgfcO4XMt95cVV4tF
	qB1tTWcIaSzcPGMgjLaXBDH/tGZf3oqKstVNDm6vnYXGKjqqpvyTW8N0FhG1OkrbVVe2rEEdG2C
	/hSYvdDNm9+5lZ2cmo3SjBjdSMy2OCDk6aSIy0L0MeHI+QkSebQgO13dAqkfjPhF7b6aTxmkkNz
	Y6QiavVS5cTkav+uoAt7XLo51/wZ3GraBJ353Py+pGM3Wjhc8dqDB3Ru/PER8v2551JikTiFXEy
	0/hLq96R1TjuH1OeobswoXy+UJ8CCHjGHKQRTG9iklLE3TYm0Gok4E5DcibFzEQ3OF3eMtizQHX
	j6bts/a4Obcd8eCtyZ2CcfthEuibCIT7Xjvsk7iaYRyRk6ptH8XFyoHc2Zb3/tRPpdSrmA8RzSB
	rgcdWnIXTiVPs19TDApclgxTva7OBzhTco10kXzTKxAuv9KER1cNLRcReaPQDvKhgmv37Qbk20i
	P24JqFmZzmaCoe6hxSP7pkZ01xm82+ETGDalRljdKF3WTDJEopiTb9j7PKHKOPHO8P6Jazp1M1E
	lcWryqhB/zzKQZ2lctw4xHpOzMUZ27cUqy9f1rZcl847lVREFN0=
X-Received: by 2002:a05:600c:1389:b0:4bb:7347:d5c0 with SMTP id 5b1f17b1804b1-4bb88826937mr634034325e9.9.1796056245088;
        Mon, 30 Nov 2026 08:30:45 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884c3063sm900147645e9.15.2026.11.30.08.30.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:30:44 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Mon, 30 Nov 2026 17:30:37 +0100
Subject: [PATCH v8 3/5] units: Add MICROOHM_PER_MILLIOHM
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
Message-Id: <20261130-topic-sm8x50-iio-max34417-adc-v8-3-6efef2782816@linaro.org>
References: <20261130-topic-sm8x50-iio-max34417-adc-v8-0-6efef2782816@linaro.org>
In-Reply-To: <20261130-topic-sm8x50-iio-max34417-adc-v8-0-6efef2782816@linaro.org>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, linux-iio@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux@analog.com, 
 linux-doc@vger.kernel.org, Andy Shevchenko <andriy.shevchenko@intel.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=752;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=cnsE6Rty2kHjp5UHfqBxfMJnIeP4xl6QvSVOiuFliMw=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrDaSv53dmZh1c9YksEUkjHjcVVIerLXEytuJ7fgSN
 D3zkeoGJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaw2krwAKCRB33NvayMhJ0fyDD/
 98EVWyYIRaULr6/U3FxFPwFYT+EN0Kzg7TbaKuPjteQNRSdBa4FgUOkEfhUZ9bH03gcXbv6jHe8Two
 5TFVF3JbnieR6A2fFSWir0KKFal/Wuc5OFANL46YBUkSdvGBJAtJmkG2sifQbpZLaVyPUUVbuTXM2h
 AkxW3Vq44tdgRnBUoKe05EDvCNX1AXHOd/nf7ghXURUfs0L350mv9paZgGhVarA40vluk5+eS3LQAH
 HOflfHG2G5RGX9x+1YtCDKIqhiBWqSfYnz+zXJaHYJ9ALdcmFWjJB1DWvULrkNFesICy8jrt2yhXh1
 fJKHNd6uYheWlDzz3t/RlwuX/5OYj7OHUGpm7ooaAwAy0cpofism4FpFW3jj7OaVYvx931kQGBVecj
 efKr/8NXM5uD5oeQGa0Bs0KPH5t8gRXP5evPRBD/PHQrRiq77l1fo7M3zYv8LFrDkYDEpSgTqAt93Z
 IlbsKPn/f9x82Hz/HBoY7MVNoTlhwHP8cj1HNMVOSByzEG9Yev/dQGmwTcBQP2gEUesH0ahRXp0Mby
 vZvHRMNR2bPlLK5L4RgXZy76AA4cijatO+klmB+LpjFN2JCVVJPAPQrrAVsnEifGLHw07hF/mtkVU/
 32rPNBjM1FSR4Vtc/Di68AfULjtax4TayhfwLq0dyOjoEdrRAIus8AuqrNdQ==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

Add the MICROOHM_PER_MILLIOHM macro to units.h to support resistance
unit conversions.

Suggested-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 include/linux/units.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/include/linux/units.h b/include/linux/units.h
index c6d78988613a..784a2b6f57d9 100644
--- a/include/linux/units.h
+++ b/include/linux/units.h
@@ -60,6 +60,8 @@
 #define MICROJOULE_PER_JOULE	1000000UL
 #define NANOJOULE_PER_JOULE	1000000000UL
 
+#define MICROOHM_PER_MILLIOHM	1000UL
+
 #define BYTES_PER_KBIT		(KILO / BITS_PER_BYTE)
 #define BYTES_PER_MBIT		(MEGA / BITS_PER_BYTE)
 #define BYTES_PER_GBIT		(GIGA / BITS_PER_BYTE)

-- 
2.34.1

