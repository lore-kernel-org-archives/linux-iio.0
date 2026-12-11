Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796947740;
	b=ClOGwm37x63V6Ih0Xu46aeB6ItJrwGlmbbJOEVSfiUi6bpgiiUJYiJbk1hY8FQ1aqrGc
	 Qlxv86/HlCU/2+A9k+xA5Rd/0GuZqF8YW1FnbdGSaIehhCs8vleKlOnc/kw2D3H48XgQ9
	 NlVMXacJP/qx6Reazx6bzvF/K0xhGua5wV4448hyJXMBYqMQrqKR3BBrpfTIQCIC6LMSC
	 sktzQ06ZTNctVm40xJ6Bx8GX2PobxO63Y/Vp1Xn+gBjQrsITvf+NriiqLa45slp9vTuFH
	 IMB0dbwzNidLu8GBhyJX1ZqXEpYwpOcqbHmDRsziV+XLew28Gj1OZhFp3xZLrSiWN/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796947740;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Sr09AYubpzFYL7kTTiutmt8mBOGrYc4yuW1JGTnwqPA=;
	b=RxYKEx45QP3jZZjLpYKqSVrgpVnDXkpNPJOoc70C2ebSg7Fvp9BIjWOwSx5E0wSZCZlQ
	 a74epmyfWgC1xewysKmHRnfNZIbzWarpGFcwgKAwCE/OdshoSb4je06zIoiJx7Dvdbb+v
	 1pN8cjdgNdoWT+MA3SPfETJOVNi3K7UhSeRBfXNeQJwD5q6hXmJ/QxlBkxncmkaDr+nUa
	 yxLXK1IpKZJKg//jSxaelGW+vUF46NcMU0mLIrmfV0NVHCyzGbL0vFsSnUIfL/4Sag0gt
	 rMqW450osJKHOPdjQpVvLUUU0IdH+TueZE8kPmcBsyrEqJur1qLpQ4tv7XkyI1TKq/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pexA6wRc;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF182606A31D
	for <linux-iio@vger.kernel.org>; Fri, 11 Dec 2026 00:08:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF182606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pexA6wRc
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f03f3631b2so484965ad.2
        for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 16:08:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796947739; x=1797552539; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Sr09AYubpzFYL7kTTiutmt8mBOGrYc4yuW1JGTnwqPA=;
        b=pexA6wRcpuLO4z9MzhgO6dad5LO8m3wFQxWCX1/sZD9h/Q3q7M1C0FsTy0w7ycCcYX
         cDXDMxQXtJ3K77WlEMMIfu+LQc7EkIY7w1b7KknuHvfKwTn6rh7ul/Ysc9g+9qzie9Vf
         FR4f3iJRN5BA0p76aNdK+zB5FzN9TbHB69iDnbF1GizDsm3wUhi1lwwv+8oKaZhDzCY+
         /p1HJYkkvapl3shBWH/QQTZExs3EHDQeCVHVqme6Q9cEMGTIXMztpJUIEXrSNwbZZL+j
         hBMVPlhF5QQGnnxj6YNJwkH895XuJvvH67p/PQcZDAljcbkuFP5ZV/Sn+rbXG+qSZnej
         hz3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796947739; x=1797552539;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sr09AYubpzFYL7kTTiutmt8mBOGrYc4yuW1JGTnwqPA=;
        b=DhDBapoWaLDmgfoFc+whumfMlzXYbZsbX4nSRyWJ7Pip+IxxV85bqq8iEkN27xOMKm
         F5KGjwHc69+UL2FnLklOAGs0n4ZyKZJOVlj/dzcKbHoUB3YbDbQbce6Yg9FYkArkSlTZ
         cbvk5fvvHdrtPWo2Hn/PI4BE3/paQDyUp4f2mafg4pJnmfCG15shm8nyia1NmSB8NN7w
         f8xyVHByexOQ4DEJDX1cYAMazRRTS1TS+m6qpPZfSON1Dkvgq/kC6hG2OxCiRjK4tDMN
         Xmlkss9t+FCtD61Y1m0gM7/Lu2boTIU/kQW0hmd+4BAxqOU1YCCU2h02IzeYItzxc5Lh
         aysQ==
X-Forwarded-Encrypted: i=1; AL+hErESdxy16C1iDr03/f2YCxIMhmQtfiukkZ85sV57rPR4sPuPKu1NhJmZlIYojNtH43EzyzRljb604z4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfq7uZJAtqjT+jeDHyiimsulxAM7RQUagxOOWFqBkQc4miskq2
	v5qBRBYGIeuyx9eFzzZm+UVJEje2qcWL2tKZ16mT54UGfgjCaWtZq5kzxIHIkw==
X-Gm-Gg: AZFdTZeqY7iB69mFrejy5Iu/uTbVN6HPhjwMmC3LNoSN/tPFZBmqfhIsug5GDcW3Mw7
	I0PeubhmbDkFid1DLg8PkG7/cllDG7YlH/BUV7mnApnnP72UINtdzA0DBO5oXgyvTCFuJkaoaX0
	vJrMovAlOultBtlsC+iTlccbnsoVNLF4J6kxiOqk1wD80EIaBote9TIibNaeLfdhAeM5nNhK65W
	E//D/mKw8qJGsj0Vf3rW1g/XLZLa1oQTt7J5zFpl28z+m5BRnoUurtCfcIAxJUmHZh/+EeIL9ai
	UolFohZxcdDb/yTCeMdDuL4jeE1qYhQjlfZKfmuLbVxEkwbQ1FWXqUF2wV/+8ODSc+rgzzcZXwA
	ay+amAudM23unBnKhc63QZpnqfIfFxYUalrI8cRkjAk63aakLc2bbUwPy/DnbW2Qcx0uqP2SYJ5
	JHQrpAyq7cd7qtJ3IB/SJ92NLMAvw6s0gOqibmgRAKUektqszeHBXMfc5hR71LSBL0RCrJM8+0E
	PyNtF9wwWc4IYIihnJeWEcGFpCv2BTTJM3wdN9Qvg/4wWk5kzVMF/QFeobKE6Zy/gIuDDVfi9L6
	1XDrakKNlxAxXrugg7EQpm5U+HMvwBgxoY+1XqNkcG7TpJAAScLaTd7Q5Tmj/HTIn0xWpvvEtmH
	nUN9qGVrqNGEU9Ew=
X-Received: by 2002:a17:903:1cc:b0:2f0:22b2:bfe2 with SMTP id d9443c01a7336-2f47b8fb99fmr8843235ad.31.1796947739058;
        Thu, 10 Dec 2026 16:08:59 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d990b4dsm3169305ad.30.2026.12.10.16.08.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 16:08:58 -0800 (PST)
From: Chi-Wen Weng <cwweng.linux@gmail.com>
To: jic23@kernel.org
Cc: andy@kernel.org,
	dlechner@baylibre.com,
	nuno.sa@analog.com,
	benato.denis96@gmail.com,
	linux-iio@vger.kernel.org,
	cwweng@nuvoton.com,
	cwweng.linux@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH v2] iio: trigger: Initialize pollfunc IRQ to zero
Date: Fri, 11 Dec 2026 08:08:16 +0800
Message-Id: <20261211000816.2455201-1-cwweng.linux@gmail.com>
X-Mailer: git-send-email 2.25.1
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

From: Chi-Wen Weng <cwweng@nuvoton.com>

The suspend and resume triggering helpers check whether pf->irq
is positive before operating on the associated IRQ.

However, iio_alloc_pollfunc() leaves pf->irq uninitialized until
the pollfunc is first attached to a trigger. Calling these helpers
before the first attachment may therefore operate on an invalid
or unrelated IRQ.

Initialize pf->irq to zero when allocating the pollfunc,
consistent with the normal detach path.

Fixes: 2837efdc7cef ("iio: trigger: allow devices to suspend/resume theirs associated trigger")
Link: https://lore.kernel.org/all/20261129001728.41b338e1@jic23-hlaptop/
Cc: stable@vger.kernel.org
Signed-off-by: Chi-Wen Weng <cwweng@nuvoton.com>
---
Changes in v2:
- Remove the blank line before Signed-off-by (Andy).

 drivers/iio/industrialio-trigger.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/iio/industrialio-trigger.c b/drivers/iio/industrialio-trigger.c
index 1078ffa8e06a..f4bfcf470713 100644
--- a/drivers/iio/industrialio-trigger.c
+++ b/drivers/iio/industrialio-trigger.c
@@ -386,6 +386,7 @@ struct iio_poll_func
 	pf->thread = thread;
 	pf->type = type;
 	pf->indio_dev = indio_dev;
+	pf->irq = 0;
 
 	return pf;
 }
-- 
2.25.1

