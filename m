Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796787931;
	b=XR7gNqJPZwNzLdZkElSxeRtSSQtpfjVCab0CT8C/7RF7H/0BZFc3MFazschX9WPzBkBF
	 5hI0E2Bv9d1+BTAH8NqXqdsgrBoFClxWwq3mgHXpYOLk8gTMTtWwzdGusuSnQo4RCHhQq
	 piPoUK2fu4n8gxgLiyKJ5udQtoS8IE61BvRi/cEzuc87ojyXVR0bkivs00oczmavFWIUV
	 uZGIgJbH26/OIFxpa9Korho71LRqxtFpXgUD2nLnrGKee80Oprbm8gcabrb9lnIQvj4dz
	 cRnVeYrolNWRPCVk/p7w0glIRmdh4hsvGqj5JdJcsZDaFv7C7Tn+QBxfjGldHk6Epcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796787931;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=NEYpa/o/J2qHaVKpZqTI6Z9jWpJgPG6/B69l4xhwnGs=;
	b=m75aESLxC4Jx+yGwY1zFvUKVXkIg9k5H76sb+DiygXO/kLCiuaWtxa0NlhGeVXV7X4Pg
	 VdfAVTjDa1Ur97vBOObU4I3KAPfORNOPPRbN7QwCFel4t40/cQ3Lhqykoe8Xa3isPqXZI
	 GUK3Rkjnx9R1EVDeVbSrtaoSzh7DeaJz0+4J/c+4NZPxVT9Q43uevMewNouow8jnadkW8
	 1TnIVNzRnNV1OmjuO8F/w/jO3un9OY7hirAQi//3XqjoFHmCBsw88QdC3jgnMzK+g2rom
	 zJPidhMRQ9tl5UjgGhNffxKVrHQj1ZjgHBLlUwMaV1lmozGC/0TaU17w6ay0kbo3+mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IpF+pOMl;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADA1C606A31D
	for <linux-iio@vger.kernel.org>; Wed,  9 Dec 2026 03:45:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADA1C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IpF+pOMl
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b3a42a4bcdso270708a91.0
        for <linux-iio@vger.kernel.org>; Tue, 08 Dec 2026 19:45:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796787930; x=1797392730; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NEYpa/o/J2qHaVKpZqTI6Z9jWpJgPG6/B69l4xhwnGs=;
        b=IpF+pOMlvMEQaTMbyzDz/5hJ9BFRsje6dt7SRtpJGwWwO1ejwNBdVn0h1EVpekB62x
         Ve8rWFS6u3Y2NYRyV2RHYTLFmHDF1nrWpGcrguiNPtFmgbh7KbPYq8fhOoUVV1j7jpeF
         0IV7ITySS/RRO4J7aaIU/oR3TDf0IkYDMYZDPhhaqNeTsrwBJh4VIrzHD2IkRF0IzCpK
         bWKd39oLjmj5/pvGmvP1csB7XIIQaE4616FvYAMo8daqRYm+lwEJiGohy4fcxNykp1n/
         JdCsRHVNJYhMKkAWxUYGa4oyMKz7tZAW8ed5Kuu60Y8UGtr/3eV85sdifYqboP/S7OPh
         5dJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796787930; x=1797392730;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NEYpa/o/J2qHaVKpZqTI6Z9jWpJgPG6/B69l4xhwnGs=;
        b=PQubahb6w+LA5j90QABOAw+6Rxgm0vLl/bhAo8LI4Gk2EUp3NBjLHBj4myjn/oKqut
         gHT/33wlJ1nxPtcLMoJP27EPPTCNNVEWs3W44IJrPijSvzwmka+0maHCXI3qXm3hcd6J
         W80qZbM3+5sEDgN2Na0kojvd6sqMOee39/7KVkUDQDgcqN5nOn9LmsXWetNDfpoq4EWy
         /PXiJrBQFzFPsYxX8veZ1DTyDd/hNW8XtScDXdh7ytfbO85rr7FPg8FCBzucwkU+lZbl
         B78LTMzHMaZLSxVcH335UNkzUQz1cArec6L1H2hzzvYpkACRbvQSb+rZ/sN885L76w48
         40PQ==
X-Gm-Message-State: AB4q+uG9rtyGF2plmUK9X3Dr6nu1mKFpqxCuOm1IAloLYTKDTd7RUtHE
	rwWpw3nnmGDGjJOTALVUTRkivTdCYPIUev9Eww6Ea/F5XNODjCgDwIaG1cOhZH5ZYqY=
X-Gm-Gg: AZFdTZdmDnPbjXd0AnrkwgAkvOxwp/u2AqZJ6Ecp/+lE0ouxLAmtnevKaU8cmopOmLs
	OiFOStcJMgn6Iq1XA+Fgu+29eIFDaE9lCBdwMtKF5ffYgEEiqQrvrSXVLAwotOBiV8ibmAKYtsH
	Y7Rygwk7TGdXOhJdTp1tNmnrqXhp2tuMrAen5YsvpkOMFkC3wi9hlf59pU57EBBA2jeG+ZqUCuE
	ZYRYKHJbq26CD+L08rsncBzCDH2J6onegzumGLq2eqdZXMsSR2tkFJugxlvBcJqccty05sy3VOF
	W37HG0GCidh8D4LNVIFE4Z+KS27R0TBNC+aylGUWoWC0GGIL+CyeCTtCa+6eOFMsYeMoqYxuP1r
	7byE8rWon1QN5MD1LDPuMm4mpRL9PrdSUq+v+2rJgDiuT41W8a1b8ckRGaV1UIwd2nTBci4yqVV
	VX8ING94YPiZnJwrBWkrfYL6ZQmW8BcAwjLIEaxkKjRsOEDIoXNUVnkCGAX0w+LAPmEWRB58zc9
	GZg0L8l4c5bHk1iOI6bW/DB/zOEJjosvXqy5fhcY/VcyhWMPStntA6vEJL16ufQ5qGWEDLinImu
	GfyM/KChPhQ1vBzFHNIIzpk0VA0kIswUCQ1MPYaRwQ7fUvKq9MrLfqNCj/nj9Xg8cvtlZHMBMqI
	fW3Y3nd9HRJOO/Yi9aFJsAVdgIwg3E73D
X-Received: by 2002:a17:90b:2882:b0:3b0:a757:e372 with SMTP id 98e67ed59e1d1-3b86f509c49mr1568834a91.47.1796787929843;
        Tue, 08 Dec 2026 19:45:29 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org. [2605:bc80:3010:104:21e:67ff:fefd:7034])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884b0db16sm45211a91.5.2026.12.08.19.45.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:45:29 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 0/3] iio: potentiometer: max5481: Fix concurrency and
 firmware match handling
Date: Wed, 09 Dec 2026 03:45:27 +0000
Message-Id: <20261209-max5481-cleanups-v1-0-c9a76d882c65@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBG4auQWdOkLWisVyEuavmrQ7CSjhgSw
 t2puPwW760kyAyha7VSxpeF36nA1BWFp08PKO6LyWp7NlY79fLLqb0YFUb4NE+iNJroou5di4Z
 KNmVEXo5ld/tb5vuA8Pl9aNt2y9GJkXQAAAA=
X-Change-ID: 20261209-max5481-cleanups-0e3f9f0d94e3
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0

This series fix a DMA buffer race, guards against a NULL spi_device_id
lookup, and updates managed cleanup registration in the MAX5481 driver.

Changes were found with code inspection and compile-tested with W=1 on
x86_64 (no physical hardware available for runtime testing).
  

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (3):
      iio: potentiometer: max5481: Protect DMA buffer with a mutex
      iio: potentiometer: max5481: Use spi_get_device_match_data() and guard id
      iio: potentiometer: max5481: Use devm_add_action_or_reset() and drop unused header

 drivers/iio/potentiometer/max5481.c | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)
---
base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
change-id: 20261209-max5481-cleanups-0e3f9f0d94e3

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>

