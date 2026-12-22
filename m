Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797918632;
	b=L4/hca9zM3hEFlITJ29AhiPZxADswK2YZZT4uebH8tnMdpd3HUb+1U47/cm46+Xx1/B7
	 sMxmJEEbiUbojGun9VyhVKRyPGTDpl0EhotYZ/AdvHajbZljDS3/QcNAo0FN57GH/OeHJ
	 oCuHawTHN/kY9Z6SugqgL+Z+F++KIeX9iug8246oDLEOLBonBfBoqs5yfjUpFBEYIWUta
	 mZxDwEFjhp27TdUYxLI6lQJ9zoNfclko7fk/WASnQEsiKGtu9cOwPZU+cgEOa1yef5HI3
	 u3xQugJs+c58gCqAmgN8v85h7ZaZ1PANYwWdSbat/ipZteA6esIC9l1XjWdYzWo7ZOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797918632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=arITTNYYIgI61cZZmJYviz3ZOZiMkHukmhhlOMtHB5U=;
	b=PwkgHnvUu9VEZGLyJf/DqMIBJoqaB9M4kgt2NK+TehLtubS23G+lKKa7+rYOLOuAywl4
	 X7Gmo91J90T5EI+Mqa+yD9SRAX6gX7/M3RZawZOwZkjetdfmEfd0OrhPtyPwrGAvd1SAw
	 RaU249fZmYig7CR5aTOsQyiCI6wqQ2VbYU25UAfYOxB3HfDcX0EgsSv/4Wmb4eVrOjXU/
	 fYFQBr7TKynvcz64BRmhdUKzq8y6NjtbLEHPCuiwhtzeKZhU+Jaya6n1PDq3jaL6eOU18
	 2cff4ryPz45oNQP6cUfTEKotW+wV+flqIQ2KU5mN8MKLJrUs4W+GD8gNPluMyds1gtA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R1K1AlqZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BBD1606A333
	for <linux-iio@vger.kernel.org>; Tue, 22 Dec 2026 05:50:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BBD1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R1K1AlqZ
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-71dfc4c7511so681865eaf.0
        for <linux-iio@vger.kernel.org>; Mon, 21 Dec 2026 21:50:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797918631; cv=none;
        d=google.com; s=arc-20260327;
        b=KiHcOtHRgCHMLVwfdZLAxFGzxVh8iXTU6urU5tFjpkXQaBekCzPReRBjMuIwvXH5u/
         xGRXSlHAS7r7J2D/X76xeEx+7Fc4OFDaZeX6wd7obMBL3C4Q0How28mN9Rzt1DCNQciu
         lPkxQ8sHk4g9p26igzp75niclv5h4yBGnXCzke08Mc9WNWPv891LI3/+5hyn82zGNhSY
         iozrab9tJ10gUuSWaMbLyNIItinSCk9/A4jM6K+aeWuEQ1Ip8ZvG3TYZVWoclPTsrpSL
         Xqs0dAod3NCUU7qNiiTnJuoFIsLcmTWgu6D/KwK94yZFLhcqbaHIG03iiz0ztN2ZQx6Q
         YT7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=arITTNYYIgI61cZZmJYviz3ZOZiMkHukmhhlOMtHB5U=;
        fh=/txJ+m85XV+UQvDdA0r5IyyX4eSOAtHUz8WPukdZkIs=;
        b=JC5SHk7Z9NLYW7zFycaY9Fo5F49AT+n3x6x+LLdaUtBYFy9O7obaYobQLIVzFf8EuN
         +dbKJfCJpT7fGIg6uBhGRCMFOIzYK4cBXGTIw/NjubqbfaETBDQN0Ln4pi3pABfzA6iv
         LEjQ3GEXIBdxgep3+mU5aCVxaWSF2sG/6m2ynpuO82QAAeqvMhPLCT0VMexSotTjWoPv
         /7FPbeAWRrHBC4NhD2m9ir2te2QtGkjrcQy/JO9KtyiftKVgyS0wl3QCGbx+ZX0H9oqF
         APyQLF2tT7a8AsvDWnteBTJ+gU58W3IVz8wf8t4xw3rF71v5zMDgTEF+edvSvBl2B7w6
         eXmQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797918631; x=1798523431; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=arITTNYYIgI61cZZmJYviz3ZOZiMkHukmhhlOMtHB5U=;
        b=R1K1AlqZ+jk8EoBqt/S6mkZARr7svATUkfyYsKH28FJWdT/+AnUbG5nnTAHzhdhDsC
         opTJwzLXUs6VccB+zdSWU54Fh5Li/Y+2psoLa/DV2bUIVTHnOTfZpx5asIXJLMxmDgY7
         U1piWTnKZ5tjTcf0eU84n7fQGJ/Ey/YIppcWswFBQ9lOYs7WoDdTHPQs042iw9g0nHGC
         Bp9BOyuPesNarknAtYes8lcEofOGEY3WVfRw0wSCTjoOqXTA0JnWv+m2Ib4FpCrJJ17U
         +LhvR+kTFUvDu39kUQ/YW1esD46B0k2uI+Rj7UpRXTnGK/8ZupGH3csd+kYRCg7m9sPs
         Qjxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797918631; x=1798523431;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=arITTNYYIgI61cZZmJYviz3ZOZiMkHukmhhlOMtHB5U=;
        b=WeBs/ilg3D9Yn0kg91Okc/Wt9axL9aqtA5hvSytxQ/T0rmBjZeWFHuGdh000uZ0fJj
         HF1sh8mOaUSZBywcrNt8lUWRI3lkK6FgLM/820caZ2vMJodHYSjO0LKnHM3JCIaHMG+5
         vgyJ6wDE5y8kqEgz21SaVAdQWodWSgAR5RLhkX5Hd4+ilINE33fzfajFWxtkpt+CsUul
         NtYr8DgLsIfR8C60s/A04iiw7m4YcsLPJATV6hgr0rp41B7VHDIGRm2uHY9OG9Hj0UDT
         t0qyP0Rsc1K5EUDIl+cfBuMbj/hKUb0b/BGjXV7UQtoI1eu4Dru3dMROGANhCwRcGntw
         cYVQ==
X-Forwarded-Encrypted: i=1; AL+hErHTewkpbcsKL6uQBcDRVjHx/CJNjj/Ju+B3Wjvd4ipRjkoXo3VxNmqI/DNsz0zETTA3lgTh6pwoJNk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHi9Ek6CRy4menC056mSpCs5tD4RWZZCMAD3jZvHVnGZpswJEdX
	26RvpGxH8eTIe3uVV75v4nMjyisfFxfHV91/nNnBtWS2a6+a9vVFaoYEC6aOxwA0xScWp5YKR0r
	nQTXmRYhq6++dfQpjyMDSfCkm7LxtOgA=
X-Gm-Gg: AZFdTZfVm0JCN4tBjyKK8PPmIZ2ImesAjNkrzZZO/hd/WtfETU42iyrJEI0msAhj6ej
	TcQ4D1wJBpl9Uvo23BQ00yYOttWGYeCxjEFGRPcaMQ6HeqX2VnNuo7XQJVyFtwpLcyUxzJQHT/V
	iDNLf9qtCMqi3S2qLego1Qm9PMJVZDDHmk2S33olGwO+ipEMY5cL758ScmIb7Lcn3KaBSQox7HZ
	H89DRqFSTIuM4T+PusGtrHhHpZMoGoGdDDL5rPHNFE+ipGn5dHJR/7JUYZciI97PraKJNyjKVNH
	Pk0AQ+6/5UdGHvxDKRxjvS2P7onqw4tlk02+y9jF6g3zpEbFRW8A5g4yjDapNvqCKCwNixf2n0B
	+w8YSAG1cOKRUak2RFRGjO9xgIP4lW+OYy91ytR0+ag4T8GPh8AlymHPZtV5M2PvSodjgvWsn99
	5KfZbXirepsllaePiwHn+xVQC/vTMtSHzgWIjMSrJPQAnBNMAI
X-Received: by 2002:a05:6820:1c9e:b0:71c:3bcb:4c07 with SMTP id
 006d021491bc7-7396b490e86mr1672786eaf.27.1797918630976; Mon, 21 Dec 2026
 21:50:30 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179791455483.243262.276498704293728521@whu.edu.cn>
In-Reply-To: <179791455483.243262.276498704293728521@whu.edu.cn>
From: Vidhu Sarwal <vidhu.linux@gmail.com>
Date: Tue, 22 Dec 2026 11:20:20 +0530
X-Gm-Features: Aa3M54ohSryjXom-R4qyUwwhDKn7F0kIqUr-v0jGiDGgmGMLm00FdB6kF4iZlFU
Message-ID: <CAFqz8L+jygW2JoGseoxV-8rA2qVoOWzJigQiSDcoN4Ym=YyvSw@mail.gmail.com>
Subject: Re: [PATCH] iio: imu: inv_mpu6050: release st->lock before
 disable_irq() in suspend
To: Keqin Zhang <2024302183046@whu.edu.cn>
Cc: Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>, Jonathan Cameron <jic23@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Keqin,

Your analysis is correct, but this is already fixed by this patch:

  [PATCH 12/15] iio: imu: inv_mpu6050: don't disable the IRQ under lock
  https://lore.kernel.org/linux-iio/20261027-llm-char-misc-iio-v1-12-0d818334f6c7@linuxfoundation.org/

It was applied to the fixes-togreg branch of iio.git in mid November.
It has not reached mainline yet, which is why the bug is still visible
on v7.4-rc4.

Thanks,
Vidhu
