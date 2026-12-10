Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=130.232.247.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796909919;
	b=nyGWOdNXHgf7jyLzfp1X26eapJqcuU9qmxOQO1U0EriN1KvNWkjp0NtnmjVG0MKgijwI
	 1bey1eCnifVJN94eEJSZwm+Zr9QHV8gBdmH1GfFGQlBSZBBXEOhnf0nY5TblvFWMFokgb
	 KRgRYllcbdKbm5SsqW3mRd6/N4lEA40Lnn+cazzP+RVJnlcnutmtJtUQtdpB6PVlTLqNu
	 ekUQZOdNnX2CSKZgj3NhPTav1QckIG7AeGmq+XXIjg3yC1cKrxv8a+6MeEvZl9W/6wucU
	 zsddjUYmzfoExOFRZuXkPAlPOuDmNNsoUdAF9noMKHFmStPWfph/9mjsEiULUJmEfaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909919;
	h=DMARC-Filter:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-FEAS-BEC-Info:X-FEAS-Client-IP:
	 X-FE-Last-Public-Client-IP:X-FE-Policy-ID:X-FE-Hostname:
	 DKIM-Signature;
	bh=VYGQLEqLVG9dEmhLKTGf6vJKoS4GeJLGaFlGDD5sGUc=;
	b=pH3nEFB4SD3ALZrp/t9DFLchu+D94S80p2r0dZ3jK2u2RyrvVWciCikCtYuLzGZXGyuI
	 szlqKGr0i5l+qLC4JVBlv7yKNbKV6wDensKA3fB627SBDAPBIWvfVRyb3PPGYyxKM3POI
	 TGKI/fLkVAgKIyb2aoUbRgcmuqkQ0gCaEOKUEPc3e9rYPC0fxT6VTYbKv66X6fXrk0+Td
	 lptwY21qkKlt4mEDXdk85hL7mc/9fIY2nidPpX1L8nUGmExjP6ayQURpETo7WAHeeLfUR
	 UmKmEJv9UIbxjCc0L95Wkde023ZR8p/m7LleOKAOJlhDeXPtevtylIR2QO7ewt62K4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=utu.fi;
	spf=pass smtp.mailfrom=utu.fi;
	dkim=pass header.d=utu.fi header.i=@utu.fi header.a=rsa-sha256 header.s=out-utu-v3 header.b=N0dUOmxt;
	arc=none smtp.remote-ip=130.232.247.4
Received: from fortymile.utu.fi (fortymile.utu.fi [130.232.247.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B292606A329;
	Thu, 10 Dec 2026 13:38:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B292606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=utu.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=utu.fi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=utu.fi header.i=@utu.fi header.a=rsa-sha256 header.s=out-utu-v3 header.b=N0dUOmxt
Received: from smtp-04.utu.fi (smtp-04.utu.fi [130.232.207.47])
	by fortymile.utu.fi  with ESMTPS id 6BADc25i026164-6BADc25k026164
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Thu, 10 Dec 2026 15:38:02 +0200
Received: from ex19-16.utu.fi ([130.232.247.56])
	by smtp-04.utu.fi with esmtps  (TLS1.2) tls TLS_ECDHE_ECDSA_WITH_AES_256_GCM_SHA384
	(Exim 4.95)
	(envelope-from <jaakko.ma.koivisto@utu.fi>)
	id 1xbeLS-00EJ5s-CM;
	Thu, 10 Dec 2026 15:38:02 +0200
Received: from lorpotin (91.145.105.139) by ex19-16.utu.fi (130.232.247.56)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 15:38:02 +0200
From: Jaakko Koivisto <jmatko@utu.fi>
To: Andreas Klinger <ak@it-klinger.de>, Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>, =?UTF-8?q?Nuno=20S=C3=A1?=
	<nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>
CC: <linux-iio@vger.kernel.org>, <linux-kernel@vger.kernel.org>, Jaakko
 Koivisto <jmatko@utu.fi>
Subject: [PATCH v3 2/6] iio: chemical: sgp40: Add missing header files
Date: Thu, 10 Dec 2026 15:37:52 +0200
Message-ID: <20261210133756.1122466-3-jmatko@utu.fi>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210133756.1122466-1-jmatko@utu.fi>
References: <20261210133756.1122466-1-jmatko@utu.fi>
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
Content-Type: text/plain
X-ClientProxiedBy: ex19-14.utu.fi (130.232.247.54) To ex19-16.utu.fi
 (130.232.247.56)
X-FEAS-BEC-Info: WlpIGw0aAQkEARIJHAEHBlJSCRoLAAEeDUhZUEhYSFhIWkhZXkguLT4lWFxYWFhYWFBeUVxfSFhISFpdSAIJCQMDB0YFCUYDBwEeARscBygdHB1GDgFIWUhZXkgJAygB
 HEUDBAEGDw0aRgwNSFhIWkhZXEhZW1hGWltaRlpYX0ZcX0hQSFhIWEhdSFhIWEhYSFleSAkDKAEcRQMEAQYPDRpGDA1IWEhZXUgJBgwRKAMNGgYNBEYHGg9IWEhaWUgM
 BA0LAAYNGigKCREEAQoaDUYLBwVIWEhaXUgEAQYdEEUBAQcoHg8NGkYDDRoGDQRGBxoPSFhIWVBIBh0GB0YbCSgJBgkEBw9GCwcFSFg=
X-FEAS-Client-IP: 130.232.207.47
X-FE-Last-Public-Client-IP: 130.232.207.47
X-FE-Policy-ID: 3:5:2:SYSTEM
X-FE-Hostname: fortymile.utu.fi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; d=utu.fi; s=out-utu-v3; c=relaxed/relaxed;
 h=from:to:cc:subject:date:message-id:references:mime-version:content-type;
 bh=VYGQLEqLVG9dEmhLKTGf6vJKoS4GeJLGaFlGDD5sGUc=;
 b=N0dUOmxtnMNARNkpcHmxZG5+HIeKY4/gZn/T1AnzoDhbDFWtyveAMAh6X2g4vPUpCXg40dlCGyLN
	6AJtxj+1rmicrOt4pGjzX2GmJDTI9hKhlvlDBu2FIliORscdZfEfwTbvwYveHNkr7avckCZLG7ZO
	k6xFOHzyJXlBLnXJBBgDLVDHVB2ILMznWG0F0QwvTT/J4ebBYeQt8ybBsVGStTo3LIjLmRjNPHck
	huXFUbtZNj5wAsjEA0Bz67dPW9rg/gjXYhx6R/feKFjn497nultdrUgsWuMUmDFjVSqwPJnhCdi1
	Cmd9CCqrwcNOs330gx/WSix5rhf00eSf1NG2ig==

Include missing header files to conform with include what you use
(IWYU) principle, and sort includes in alphabetic order. Missing
headers identified with the help of iwyu-tool.

Signed-off-by: Jaakko Koivisto <jmatko@utu.fi>
---
 drivers/iio/chemical/sgp40.c | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/drivers/iio/chemical/sgp40.c b/drivers/iio/chemical/sgp40.c
index 3a239fb6847f..c9e5a9b24a00 100644
--- a/drivers/iio/chemical/sgp40.c
+++ b/drivers/iio/chemical/sgp40.c
@@ -29,12 +29,23 @@
  * by writing to the out values of temp and humidityrelative.
  */
 
-#include <linux/delay.h>
+#include <asm/byteorder.h>
+#include <linux/array_size.h>
+#include <linux/bits.h>
+#include <linux/compiler_attributes.h>
 #include <linux/crc8.h>
-#include <linux/module.h>
-#include <linux/mutex.h>
+#include <linux/delay.h>
+#include <linux/dev_printk.h>
+#include <linux/device-id/i2c.h>
+#include <linux/device-id/of.h>
+#include <linux/device.h>
+#include <linux/errno.h>
 #include <linux/i2c.h>
 #include <linux/iio/iio.h>
+#include <linux/minmax.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/types.h>
 
 /*
  * floating point calculation of voc is done as integer
-- 
2.56.1

