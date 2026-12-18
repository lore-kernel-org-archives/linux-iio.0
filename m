Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591551;
	b=s23Q8qcs9nAtk6CFCbb6WOHEpe2m5Jpf4qE2e/lgksITwvZSEL6ydvM8pCXWcsvqavLp
	 4vIyubs7fkPAdtQCo1qWA5KJWFz46jDFyJdejFAcV7HZtd0ZtK99U7rMnYLQCy3+f0a4J
	 X5nOG5ySafjyGngpLDUN01w1z0yPG2xLQTt+pZ75yhgop8xpyPRa52W+NspP7W++Ry3Wm
	 ffDkBFg8/2FLs3fkQjJSgRSZaDwgl588FcAGiGyAt2OrxQ2jaCnDmna/2RFmAEq0xbzUe
	 KunGjs3mID/TXkBVimH9Qw1Fpbd7S7MO8ImbCAJH1+PhEpdnPgeQF/Q18hf2g82G+Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591551;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=gB1BRYZbahkuM1rEvQzTfPuHzLi/skbTOfB/sPBiO9c=;
	b=h3T62jL8dq4yp/aJfB3Qwzdy1xvXh12A36ITP335syXE7u3RA65O64Wi50jaPUt9LjqZ
	 vQO94omYbnSOmuw8qaMXv+JTgH3c70TbBuGimgjXN/QISbVLA7vRzAxB5lbtKnfvXJdND
	 BZT2bKD8d1gePATxQfY9gpvGWehxgLmn0rKKudQBR6DLKZ/ca4K89trfkzzcwxCkwL1Ur
	 oPUbNj97EsA3H7LZFhvMg8aqj3AexVSCoBCle5DJm9YxN0rCIDNDzobjbEt0Gg/T488gQ
	 AeAYte56yXC91HNBBphz+NbTc4VaPzTMK8+o03wYMb85u+MMc3DIi+BL4bfgAc6jm9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EgZII6s9;
	arc=none smtp.remote-ip=95.215.58.211
Received: from mta1.migadu.com (out-211.mta1.migadu.com [95.215.58.211])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC805606A32D
	for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 10:59:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC805606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EgZII6s9
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=YO2qx51s5kfcfz3s1U6SYqkmFAq+E2pJnJMKDNqrCd4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797591546; v=1; x=1798196346;
 b=EgZII6s9umuVl6aYlDlWYWvw7CI/AM2wZd55eEr59zxbkxcUK3vNVN/rklBQCdk6Al4dPf1d
 KEF+Iv7sxus3sdVTaCtliXT+GAhsvkqsCWBOip4RFX47ayrxGx4/rC+CvpNICc2LhLD7/hihwkb
 RMxjTeqR6jtVO6wFeGR/CNvE=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id bc60e6c22a6bc666;
	Fri, 18 Dec 2026 10:59:04 +0000
X-Mizu-Trace-ID: bc60e6c22a6bc666
X-Migadu-Flow: FLOW_OUT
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
Subject: Re: [PATCH 0/3] iio: use devm_get_regulator_enable()
From: Siratul Islam <siratul.islam@linux.dev>
To: Paul Louvel <paul.louvel@bootlin.com>
Cc: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Kevin Tsai <ktsai@capellamicro.com>, 
 linux-iio@vger.kernel.org, Thomas Petazzoni <thomas.petazzoni@bootlin.com>
In-Reply-To: <20261218-iio-devm-regulator-get-enable-v1-0-b00a80ef4864@bootlin.com>
References: <20261218-iio-devm-regulator-get-enable-v1-0-b00a80ef4864@bootlin.com>
Date: Fri, 18 Dec 2026 16:58:49 +0600
Message-Id: <179759152957.15393.5983561957314430824.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1797591535; l=995;
 i=siratul.islam@linux.dev; h=from:subject:message-id;
 bh=YO2qx51s5kfcfz3s1U6SYqkmFAq+E2pJnJMKDNqrCd4=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAg+/WbDJbmZCHSQKMbMrWYNr61BdGVW
 3NQdfyhdtvQb5IAAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QKdXnwQ2pYDcNF/hNF1ZH5bUDWPMIskDjluFgJjMhAyYo+PrlocGQ31yC//lcT3Zlte6dCmFj41
 0Y6kSA/4WtQg=
X-Developer-Key: i=siratul.islam@linux.dev; a=openssh;
 fpr=SHA256:4URYBhQs9vb0OrhRK81uLHzlUhHomCc1AVj7iJwN1OE

> This series convert driver that still uses the devm_get_regulator() +
> regulator_enable() combo.
A typo in your title devm_regulator_get_enable()*. But the series LGTM.
> 
> Thanks,
> 
> ---
> Paul Louvel (3):
>       iio: dac: ds4424: use devm_regulator_get_enable()
>       iio: light: cm36651: use devm_regulator_get_enable()
>       iio: light: gp2ap020a00f: use devm_regulator_get_enable()
> 
>  drivers/iio/dac/ds4424.c         | 30 ++++++++----------------------
>  drivers/iio/light/cm36651.c      | 20 +++++---------------
>  drivers/iio/light/gp2ap020a00f.c | 18 +++++-------------
>  3 files changed, 18 insertions(+), 50 deletions(-)
> ---
> base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
> change-id: 20261218-iio-devm-regulator-get-enable-68e3b466fbc5
> 
> Best regards,
> --
> Paul Louvel, Bootlin
> Embedded Linux and Kernel engineering
> https://bootlin.com

Reviewed-by: Siratul Islam <siratul.islam@linux.dev>

-- 
Best regards,
Sirat

