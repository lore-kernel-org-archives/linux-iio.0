Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584294;
	b=1kJQgIoASZ7KpvYmk7SLcCgLL7i4TKPOEcJquS6Q19swFxE24uanHKMMlXgMlXxCp8us
	 Em1RVONauv4DTspLNavgWmFbY0nJysX+LrG3yDjL2qgQLgEFJaLrQ7ybh2rhY3yuQ9iEo
	 W4eqaQMrv1GXTNIDerBAiWgluFSXoPhORHZ6pK46k5tznHu9fFc1Ozayj8cj//Y6vTi1d
	 6Iz2T7XTlO85tBVtcn45GWHiopZadjTPc0bjsWTZzo+2XIo5HdBQ7Pz2+rSjSzLAMIx1N
	 DVaznmmPVt8rZafzirUSugJSz3JCYINurVu3E58HG13EOigLvJpYB8pw6NBgON++UhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584294;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=hVoDYLh9Q/CNOe50znCNVRDMghakz320sX6QAAZibts=;
	b=Zj1SZRFC4W/6VkxZqSIfNiM0i8Y16AYEPeo8q4ckKrZPc/7IBkQB07+rc+cy+ZOOYZGv
	 dBKdgCf0E2HxMct0ILwOccWAeYFTkfgqXIr2CM8jZUsfEwBJFbOZ34JNCveIjSVxBQgt/
	 BsVKC5r1Heb+sR1nKQMFjTuBWgnCHQuRD/uQvAVJ85H+jgcJ+657SWD29/kr+X9oHPMNI
	 mytimSpBnuMTDt3roW7efcfQ/ZmNBlO7FFfd4eJYv8hVoU5N4D/8CLlcWxR2Ugwk+hSv4
	 +0jYtmqZP75EkgXbiqbWIAlK/YBnbnPAphIlsr3z7HznagpIUELPqSGt5oLyqLCge8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eYERpjAR;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4806606A32D
	for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 08:58:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4806606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eYERpjAR
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b58cdb9088so730954a91.0
        for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 00:58:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797584293; x=1798189093; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hVoDYLh9Q/CNOe50znCNVRDMghakz320sX6QAAZibts=;
        b=eYERpjARznAAPl/SlZMJcomz1vVk+ALCTeruisIkkQJrFexUfcPk7Q472z+NhY0wUa
         pr5br1VgZlp5X8dWx5O5KOYg46f8EUE73dFfB7+PmAza+hJWio4GRD6gVJQEOzqdNZUs
         AZcDWH/w6FKiZSQRBL5nIr8P5IFxERk8bR7XXRPmwrNM9BbMxX+VkOwH8AaBzR4yo1Vi
         ccinzEykAIDOzJVtiXVQiWUZSmHapW6eCTqmOzq8lVJTA5CRUBJ5SABfZBdpLHmieO5y
         H5BRIb//pyNbI4TXPiAIa1/hkxfw/e7doBdJMdRiRPzDE2hAPkZKri37/yByvSK3JQH1
         xExw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584293; x=1798189093;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hVoDYLh9Q/CNOe50znCNVRDMghakz320sX6QAAZibts=;
        b=STQK5xQtDr1PvOMJS8b5FAbJsZYJTBbZ8wbPS71nFLgoTNElBNgeYl7dBCycO75irO
         t8CuD/tigXUDT0U7+oqn3X2mvViCqyngYGObhTm8VLc1CFfX213lb0R34iOd2Y7YmbLH
         wO69XfVuQvRfGrjsmmGXzvq8EbudDqnrXSnGNEWLA5qNoynhVEXErGgUH8kIhdSCmm0v
         bNWY/sb3u+fhRA5WXRxhSAIOFemY+TcJAtX8DsBZ0L9UO444bD38KJZUDm4CKnkIRkeh
         IKoixw3ggu2DGwNQ3gDKTQdYGD+dQ8H1FvSPTjC82L22zsMrgDYiuxgj+LJq0Xc4tg7U
         ZqWA==
X-Forwarded-Encrypted: i=1; AL+hErGlEBZBDMJ2Ohq70txQNat0WAYM9Y3kbsCqECmEL02imWS2A52vVSs+CIKxBWMCN2ZFbHaXp1Bv/WU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHoG0jA0UVPJ7Ldlwm6gxS41oWofltE7+EXO/eugLMPaSxpcky3
	CAIJVn3aTbxBeZtQo4Rd/W42owCvexYF+rbCT6Tu//DkQ1RxfmEDS3f9
X-Gm-Gg: AZFdTZfzOz5Xhce8C0V1Z3lWq129tg+C+rIz65A5vTIfE/sZOMXKw+Fspo6sSxVQ9pI
	Mg6SmyOen78HNiP7d4dcZHBvAFdCXDKoCvrc73en/JANOlha9ksQYEhMUN/Q+kvPbuHKtBhzsFY
	gcQwGzEuXDUW6MfcK1k6hoiRY34ZBLo12/I3mqPUfn1KEHo/NJp3t+4PGU2+4bWacKQ535olvGB
	xcVk3rcuhvSeSeK50tF4s5izu7+oWGBGXnZswRp9/JnPWU5r/kZCRyna1hnOoNUFiekIOpRdRkl
	HvgRp1ygyB4GJN1ak6EHYZxUYG1s2M7CLX9vNCWtqw71TZH0oM+eDu5h0altGzHK7eao+rSp5aM
	DED+tkbKoo6bxbmIpBIEAPvFXkpWxSMV4Jjm/FA6DhNzpG6bZh+7nTMX6JmVGuzTs76CuhZQU2D
	g4t9GCk4VQtwS2yYk7n+dPLZs/NdpEsDPzlJcaUXIQVIRmK9YsW76ZXx+4nVSnmYb3amcqGvw3C
	+IQUDXrLIz5K1gRjlPVLSZEayoHWqgTNFtiH+xGi2mh21OXFvngsKY190ATXR7nc390fMU7Xctm
	ODnNOZeARpEBF9zDh3NUF867gQnGOMLrudNJmgUOIQYHPLOTRQv0Rf1K8XCn9AAbnU8q91P6DQ/
	WHOmztpqTCuca05EewFcvAkRnoy9OmNv7bDNcCV/BvcvS9Ui3oWn4
X-Received: by 2002:a17:90b:48d0:b0:3b8:a67d:ba5f with SMTP id 98e67ed59e1d1-3b98f679761mr1158172a91.15.1797584293055;
        Fri, 18 Dec 2026 00:58:13 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org. [2605:bc80:3010:104:21e:67ff:fefd:7034])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbbd9bsm20363684a91.17.2026.12.18.00.58.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:58:12 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH v4 0/6] iio: potentiometer: max5481: Fix concurrency and
 firmware match handling
Date: Fri, 18 Dec 2026 08:57:50 +0000
Message-Id: <20261218-b4-max5481-cleanups-v4-0-ec082fa009c0@gmail.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32Nyw6CMBBFf4XM2jEdKARd+R+GxVAHqOGVFgiG8
 O8W3Ls8ybnnbuDFWfFwjzZwslhvhz6AvkRgGu5rQfsKDLGKM4pJYamx4zXVOaFphft59JizZsl
 ImaRKISxHJ5Vdz+qz+LGfy7eY6UgdRmP9NLjPebvQ4f1/WAgVJqxUld3SUjQ96o5tezVDB8W+7
 1/sTknXyAAAAA==
X-Change-ID: 20261210-b4-max5481-cleanups-8a4ae610c3f5
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>, 
 linux-iio@vger.kernel.org, Siratul Islam <siratul.islam@linux.dev>, 
 Joshua Crofts <crofts@kernel.org>
X-Mailer: b4 0.16.0

Serialize SPI transfers with a mutex, clean up header includes, and
avoid dereferencing a NULL spi_device_id pointer when max5481_probe()
is reached without a matching firmware node or SPI device ID.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Changes in v4:
- Patch 3: replace <linux/err.h> with <linux/errno.h>, drop
  <linux/device.h>, replace <linux/mod_devicetable.h> with
  <linux/device-id/of.h> and <linux/device-id/spi.h>, and list each
  added header rationale below the --- line.
- Patches 4 and 5: define the per-device config structs in multiline
  format from patch 4 to avoid reformatting churn in patch 5.
- Patch 6: describe the missing match case (such as driver_override),
  fix the commit message typo, and add the Fixes tag.

To: Jonathan Cameron <jic23@kernel.org>
To: David Lechner <dlechner@baylibre.com>
To: Nuno Sá <nuno.sa@analog.com>
To: Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org

---
Oscar Alejandro Sánchez Lucero (6):
      iio: potentiometer: max5481: Protect DMA buffer with a mutex
      iio: potentiometer: max5481: Group IIO headers separately
      iio: potentiometer: max5481: Add direct header includes
      iio: potentiometer: max5481: Drop variant enum and use individual config structs
      iio: potentiometer: max5481: Store chip name in configuration struct
      iio: potentiometer: max5481: Use spi_get_device_match_data()

 drivers/iio/potentiometer/max5481.c | 74 +++++++++++++++++++++++--------------
 1 file changed, 47 insertions(+), 27 deletions(-)
---
base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
change-id: 20261210-b4-max5481-cleanups-8a4ae610c3f5

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>

