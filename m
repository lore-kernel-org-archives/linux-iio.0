Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796703072;
	b=H0/bgth460HU5rFonEDXkPaGDmN0tFKYY/SIa1NKIgB0MdDY9cjDomTdeTNtMTCMf/An
	 HfSURJ4ptzm/lEKK4pMHlCI52RkHhtZUTeX3PxAtu+Dr8RDHEZO5BwrfAOvjmruHjPSuW
	 WFNXq4BrbX6CX4Aj372QWmcDiMuWeIhJOB1udb3gykTr6D2aNc5mTX8NXEkjUvbXN+8YI
	 RsDXSSoBlEu4bUFkFu6YspGUKgUki7QxNckF56N2WRyFy8VxAhKLCpH6xf6VcYZy1w4Jz
	 boJGu3HVk7xd02P/wOLV4tOkDinxmtC11rt9nNecUcLqR6RQje5ALiAlouVf1n2ZcXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796703072;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-MIME-Autoconverted:Content-Type;
	bh=QvzAFcsOB8coELCJ0ld35RVYc4R7BmK/qi0xzCttiwo=;
	b=dIQPfi5Vh6JnB6rQ99jgF8wObycJ/T+baaNd0cb6KeBCRlfgYU3oe6Rk4jou57H8cUAI
	 Tm/Q3BBhEemX1pfsaBitTmPYOHIB+58gtED8hQKy0deSi6RXeUs1mLsBhHitvsjNMZJWa
	 20WBZzmT2CXTD4CkHU045TPIaG/1O4DQpvcYECCeaQ6PwhdYa80Gqknkloo6/vlXSFwCG
	 fq4jGE7xCOGLp34IvbZ5Ym+xeyFNllcnlC7676zwWCaI8/9PeL83fo/GSDaX0ukiSJYsU
	 aBjHC5gBTxlBLfHZnFpA746mfDmADzasURLAoxi78ADhILZnMKbal3ce2WFVPrJVqQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jakkapong.dev;
	spf=fail smtp.mailfrom=jakkapong.dev;
	dkim=pass header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail1 header.b=PzMDEQIo;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b="ktbSGc9/";
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ECDC606A31D
	for <linux-iio@vger.kernel.org>; Tue,  8 Dec 2026 04:11:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2ECDC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail1 header.b=PzMDEQIo;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=ktbSGc9/
DKIM-Signature: a=rsa-sha256; b=PzMDEQIor5gyqy1boLDh5aSusj6O9u4GR/XMzp42gS0mjoLpo6jQ3CMDqqfYmY+eoYbwhb6feA2BNzuwvqQcwfJBQyKs+omyqkPy2VJSZp4zIs0L/wOuRNzu5T0s/JG8EtCUZkicWiMRgTsTQaZGbgn2UxhaEzomPTeNk5Qh2vdiwDivNPgztrrW+2P8fWakemTH07dQfAr9M93wIlBr4Ltul5abIkJBZ0TLAaDDAqUybazEluSr9MWlzdL8nM/eDn0f++cS7eRFS3feLZhmRybFq4DeOyfA0uR2xGghzQ6jazK6LC7uJfqg8tSDIkFylCX/AFqapWN1ypGTGQK1fA==; s=purelymail1; d=jakkapong.dev; v=1; bh=s1YXK4zIfMkRzGmWnrS2oh4xiqTPk1gLkIzknZMPk00=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=ktbSGc9/Rz17IQVyYdPuvWHdVK4t9Bq0tJiZgQLipX2pnTqAnjbWKQj8yPG8K5655fugL92zzIAAO6CdpKfhzlru4LHP4QPmU/Q3xzrCvzd+ZBgvAJ7qj0TETmkPJ7hTCAOTYsaaPMOj4fybn2/DFhNrmCwTMDMlsXFh+AJA3HtKDVJUACHUDCc1QuhHbRSE3ET+WQsnNOu65YaGXsS88MPZD08TBHdPSAh1DaLcpBxDynARwdWP18aaTfwhuopplU4TtSSM+f5eRI43rQdofbTYpF5nfnSlTjYsDdGAP5XqH1SeCbYwAMrJ864wPV5vx2WkjIrvKI01VwD8Apa6vA==; s=purelymail1; d=purelymail.com; v=1; bh=s1YXK4zIfMkRzGmWnrS2oh4xiqTPk1gLkIzknZMPk00=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 1845159:69071:null:purelymail
X-Pm-Original-To: linux-iio@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 1996624943;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Tue, 08 Dec 2026 04:11:05 +0000 (UTC)
From: Jakkapong Saksrisuwan <me@jakkapong.dev>
To: linux-iio@vger.kernel.org
Cc: jic23@kernel.org,
	andy@kernel.org,
	dlechner@baylibre.com,
	nuno.sa@analog.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	Jakkapong Saksrisuwan <me@jakkapong.dev>
Subject: [PATCH v2 2/3] iio: adc: mcp320x: List supported parts one per line in Kconfig
Date: Tue,  8 Dec 2026 11:09:01 +0700
Message-ID: <20261208040902.66513-3-me@jakkapong.dev>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208040902.66513-1-me@jakkapong.dev>
References: <20261208040902.66513-1-me@jakkapong.dev>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail
Content-Type: text/plain; charset=UTF-8

Turn the list of supported parts in help text into one part per line.
No functional change.

Signed-off-by: Jakkapong Saksrisuwan <me@jakkapong.dev>
---

Notes:
    AI assistance: I used Claude to help word this patch.

 drivers/iio/adc/Kconfig | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/drivers/iio/adc/Kconfig b/drivers/iio/adc/Kconfig
index 251efdd43f04..23aff5d14da8 100644
--- a/drivers/iio/adc/Kconfig
+++ b/drivers/iio/adc/Kconfig
@@ -1219,10 +1219,20 @@ config MCP320X
 =09tristate "Microchip Technology MCP3x01/02/04/08 and MCP3550/1/3"
 =09depends on SPI
 =09help
-=09  Say yes here to build support for Microchip Technology's
-=09  MCP3001, MCP3002, MCP3004, MCP3008, MCP3201, MCP3202, MCP3204,
-=09  MCP3208, MCP3301, MCP3550, MCP3551 and MCP3553 analog to digital
-=09  converters.
+=09  Say yes here to build support for Microchip Technology's analog to
+=09  digital converters:
+=09  - MCP3001
+=09  - MCP3002
+=09  - MCP3004
+=09  - MCP3008
+=09  - MCP3201
+=09  - MCP3202
+=09  - MCP3204
+=09  - MCP3208
+=09  - MCP3301
+=09  - MCP3550
+=09  - MCP3551
+=09  - MCP3553
=20
 =09  This driver can also be built as a module. If so, the module will be
 =09  called mcp320x.
--=20
2.47.3

