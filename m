Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903392;
	b=ShKg69ylgCcjSd+FoOLhotxZYeJsYKsT2vSmaeRkeQEPO8REQFhuPmGVgc+2/4nTOfqv
	 WBf968PnVvq4MPEhRUzNwiWtNMJN0Y3x53mROJeMfGkiUBUGrjB8RCJlCFcHZDeKi7xWA
	 Rih87gDiORvPwWKbECddYWmeH6A1i+ABMxv2EhqVkzGA4Kjv2N44HVpfpJaX9acskhMtB
	 KzUcK1kVJbaX8dAVD0+ITN9g9iQGwMy9ibkqc+xZsJbtW4I7PgNaAZYS7QD9c+tSa14ja
	 Ocms1bfl4AD68HhJWkOrSLrHTmlkP1qKTu1w27/YB4lbbQOn+I597uhD5cKd38SkFVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AwrlCMncmGHxOQCfWu2mi98B9DHIVt0RMBxv/yUiAPY=;
	b=hBwC3nPUGqyqclZ4qNSS83VPuOFyP6KJQAFI1bUBhoZwke1ymP9kOquTarAE9dSBgd9d
	 pQd1opqXXDNtAA353MiQdIVi+PcBTFve+oWwKBH5gPWfM8zOy9WxKqP1JnVUwOoye9+oU
	 BNMUXpQpf9scepGCwJanmVCg3tETNabPsl6PjVqhQzfGpZSosPeGa+9abYdzGJ+uWNYLB
	 Rut2TKNevNNbg2J4467ZhuHzlhbZ2+ec66d2HSt0RdM07Y0wYPUC/2caBU96wPb+LmUMu
	 2sWDGyzLV0V58qrdkrHzCXCIuWvHsQmUvtQ7cAfFz+fZWncn8TaUvxYHnI8MHIAAldw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YdZVl7xs;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA0CF606A31D
	for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 11:49:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA0CF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YdZVl7xs
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b58cdb9088so978763a91.0
        for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 03:49:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796903391; x=1797508191; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AwrlCMncmGHxOQCfWu2mi98B9DHIVt0RMBxv/yUiAPY=;
        b=YdZVl7xsPjYOtqioA+sDT3WmrgfzcZSUp4lCy+Ax8OWnJEIMQjuKHGPMLvvjRdsXyD
         0U/cCQ0lbEUW9JhUBC5wTCnPxiXmQDqhwOGnQeGTeKSrloNnAeC5QAvs2glJCAfQaKte
         h6yr5SdAbZa3KN9kN2yglVcJ8PtDC/XdZCgA53cys8PekBKnQ5t2CLlgvJZwB4ETHEDn
         zh3zD1SM5fTno1Yc8JCK6bgsNNLa+5gUY2hDE5dqMiJjYPTMagpWdaVuyAZtvspXUYxN
         CxjiYh8SQANqwfYag+X5jMLDkal9mUBbKsNDUamNqxbIACL4eUSkBQaVHp9q4cQNnm9s
         q7HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796903391; x=1797508191;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AwrlCMncmGHxOQCfWu2mi98B9DHIVt0RMBxv/yUiAPY=;
        b=HX5lHdGRvhwbJqDMQv/7EV+3K0ndRHLSVhvXUzH09sCch2mzx53lo7aPsGu/59ax/h
         GQL0jtKM6Ft+D3+7/vNwbYNgTt2OiBsAEK5tX3HRe6FkPYPvz0maejp7ZSzpYGdpRoay
         VAoy7CrJ5+01cthLsBI2GRgPH1/YsiaYNvG2q9UnDjwip6BlEVn+APkplrI4Zu8ae8dB
         dwDcV3qAGsjchsfK/pkz1CpDvD8IL5x+ejk2JqzSCyavq2NRd7ticKHsPLNmszRK7/Gu
         I4RHgWDG2W7QYHHJ3c4+L8zngidYKxMMfqOLUT/3NMRkpeMr4cAE+CYgoSi8t4BE7Ddx
         6yTg==
X-Forwarded-Encrypted: i=1; AL+hErEd17AJv9JiEdjNE2FZc3X2cUIhnR9W6273tlNGtj/TU6bbgMDhUGWr3jtkQAoGk8RtF4jnLbJ3cUw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHpQsHoIWhn61HRSU3hdM5wvBlFk+zcfQ754ceEQdTO8mk9KN98
	WsiPR3nXRqQpjVU7awsd2WN2WL3g4G4UNSQHe4tMAon6EorltOaloONq
X-Gm-Gg: AZFdTZfQAr4yA4PhB4qi7KGLIGLuqFqKGEjm9+EkO1nTYVbxJAG8Y+nv6kvLrffbkNO
	9j6WdUfww1JZLlPWE07t7aFeBzMifyemNQb9sgU6NGmztCuGlzQs0q5yRzYRW1+ZqvrrO/tjO7j
	z/+h4tQp1GT/itdlWvLVGzCCD3FqoDWo4NbyD+tRDQGbDBCBwsGB/wkWHJmdWoi5czkb5U59ebQ
	pUSysL3ZSAzpWmBODrSSADxQTCGPyOoVWmTr4CQJMSuc5NFwRot1WwNw02VPsrrWxaI8Qzlm+Sa
	ObZ32USJSx3vCb1XnSi7owC8UjXmleC3F3BltHQdjmZ8FBjqyrdpAzWKiZQ33+YmPUHgsGbKn5b
	zf0sAZmdqtjBsJpSAuyBm++FAvpDgB/QTChNnPs8d16npyAhHUlv23MLYxGkT3xNBSgQE6mJg1L
	D35MB5OtY/zIxgJm/PwgxayEw6WrLttN309oF6gY+8ub56rKxTjAOh35z931efBMkNOG+5AfGZv
	zjSk9TL6Jj20qCJkOdnQTIB65/sJXnQfTMh6E35U3rm48e4yKFilGevWl9PnBncOw4o8YQhJ/RT
	lvUCfi5LjygMzAb8aVIPWwWJ1McvGwwXG56NTykHnBnft1+DflN0s3v8x8VnPxWToWogkV8nPMU
	AO1/XrMa65Ezcw+c=
X-Received: by 2002:a17:90b:184f:b0:3ac:403d:6239 with SMTP id 98e67ed59e1d1-3b86f6dc7afmr4773238a91.43.1796903391119;
        Thu, 10 Dec 2026 03:49:51 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a0528746sm3141593a91.4.2026.12.10.03.49.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:49:50 -0800 (PST)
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
Subject: [PATCH] iio: trigger: Initialize pollfunc IRQ to zero
Date: Thu, 10 Dec 2026 19:49:36 +0800
Message-Id: <20261210114936.2437932-1-cwweng.linux@gmail.com>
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

