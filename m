Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797829160;
	b=DNrqi11o78VMUpCjPSGM/8NDIXSOgkIDCk9uLnrAuAbwcXfZ7fprQXI93C1zFf0B4Ut6
	 dWIuZL/puEQb0F6BXxOMIBByQFjRz5xKSPO93fgIvmPGI7XG4Dkw5imLQVOo/C5/xqQ7t
	 Xyv7zjMI7fHyepIkVmeQsYLTgWP6AUHDIjJrymsy8P7sTpqQfmPhGuP7UPNZppMihQuC0
	 C36GIgxA+iwR/KvNFKK+Y7rQZrsV1xnhwRSdAtGgfE/ca2n8pGaqtiW5yu3cQ9VP9j+r0
	 3/rNYVXvI+73l0kA2CnydFHP+hlrzZRnDERWITz8XRA7GAKbqLuBtF560n3FPDQfxLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829160;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=PMtixPnXufhOz38xy7ZheyWWmkRTAKpQR9cM+iqRE9o=;
	b=gT/sn/RF0sarjEMAJS9Ci9bQwKZGerFUlVEr43UNtB+4R3Jwk/Kxg7kOgvUGTtVjgVck
	 AqhWpbPk9fgumg/uf+k92boh80a6F+kHrU1aJf5Lz//B6X35cBUH/uMQq72OKoUBz0uwa
	 mSnuijTErmFC/rFv7Haz39wHJYgI2wnHyVbegrP1qG1UGORoqjrPQveVGT0Ej6SoTcydz
	 J5xJUlYKJXDPgPgjyHuiPxCynF3IBNm154zzbmbYhTgyRCyK5ug1K8RIKGMbyzb0j2C4J
	 eL8oJhQz7nWGni4AuvQ9eBMiDSTbyRw7pTips62uiwOmwEbYbkSoD8z2NUI9xbF/PoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F0pLr9lW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41072606A335
	for <linux-iio@vger.kernel.org>; Mon, 21 Dec 2026 04:59:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41072606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F0pLr9lW
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b7f44f6e3aso23512187b3.1
        for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 20:59:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797829158; cv=none;
        d=google.com; s=arc-20260327;
        b=DGLijgffsFWyoJxe05+L329S8U1e1kFA5vi1SPnXeUUshUvp34DXANz1QcUUoKF0v7
         0PqbFzsqkMiJRqz9uLyHfuS6ECnEZ0FeHn4MNRA6PbfAX4cwq05TvbpT/u3wXZrie/LI
         jfyeOEa+lcGVfU20JaYA1Iv4ky7+jUK4hGN0CvrMqshpmtXeMt0lAnG13E6D5mIewpfX
         jmPrUEFEOGYIpVzYdSA1TQKhKJGfvjcO+KCEDn+lgIhs8yz0TGC6/BsHqjmaUOGFOSyD
         xteyKT2A2Ikul1A7QWFt3ZEchE7Q3Iu9ap0EEzSyjUlmQ7U2aCMzYfLtQaJCbOEJBf4J
         5z5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=PMtixPnXufhOz38xy7ZheyWWmkRTAKpQR9cM+iqRE9o=;
        fh=rQ1auGbI+Ac7tvE0rqWXDgVEAqJNXL/nuVHGA5BQPxg=;
        b=liYV3LwjZKa9KAXr9GrOQHh9ohmBDBERuWqyqHzJnX3DH4+/BKWtAJf4WLNgpS9Otw
         OgxAdVeLDzm0e9ZoF0J45pMokXHAMqmEXI+6X9ouIeCsVRxuZpcqI7iKxWiP7bvNF5NF
         nftnVxwyT7GUikxn9fLCghtoQ6v3r5INhpXdy1wz1rVOF57mkzHG4rUCm0J/LQBYZo4j
         wLdbwsVIO74xs/isMFd1J+YiUDxIbP0TQIS7sLIJIUSlOMrRGh7xfZwVx1BlwINFFtju
         59VWDU89+Mc6GHO+8aMI6b7tMcPpp3RQi7NFgdpSlGhvTSet5EiYY/ut08H3PTIG7vtT
         sEoQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797829158; x=1798433958; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PMtixPnXufhOz38xy7ZheyWWmkRTAKpQR9cM+iqRE9o=;
        b=F0pLr9lWJWOzqcHCpBySpa2xezoaQ85Pwts+I+PJ8C2teZ0r58VlWRXEzX6lqf64r4
         e1u1ZtXYUpZBaxRadCePLKSrp127dTYDK8kO9UnTdyzetggySXWuHyjkhHf2j1MwgLBv
         XXlXAQTzyMymvnV2nk2iOGqxOebP6ctwxKndvkzYSsxrFNFNDQoNebjplS1KE2xa9BID
         9QqcJC+trrHvXzLgf4BWUWyw/5Trr3gXfMDRdehoS8KfWsuz6Vzgu8XAMu9svWIwGmbb
         3ndvuLdSyyweZ/5Dl90N+wxXxWUFr4wuGktcdPVH1aNnI/OuzJDpOOXLth71g/mYVZGl
         SYtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797829158; x=1798433958;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PMtixPnXufhOz38xy7ZheyWWmkRTAKpQR9cM+iqRE9o=;
        b=Aqf+Gqbcbo2/L208gOEWVjk6DIOUuTQrymKdzG1dIJdZiPYC4kCqhjO8IS2Ly+CczQ
         PnCyvTvqKa5t03uBn4JJoqJ6/nHALuVODQg9CFao886LouZ47JAss5eD0myAvcHhoTe6
         aaQkMTgxHME2STxuTTb5XnvReezGdG/jzisJkoMWBsCoo2cMbORS0fPCaDIy3rPzvWJz
         Jn/ORJOp70t9SbdFetuGKkQ3bamgBcK1mFnrsRFw9+Mj0i4vX3IUbbP8zEemQD3LkCI3
         H3LWsQ4gUAFo5US8yKxCwt8tV0wNn0wAOXS8xsCcXwNXmTACoe7gSGGsS0Xht5sNwGjD
         a7Gw==
X-Forwarded-Encrypted: i=1; AL+hErHeUoXuTYILjgWvpxIdmoCNnPslTQY7SS8UyEsml8o40RLwSxgaWi9/AovosJAZVGs3r9ek7CrzhhQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uETXfkIKh6h/TPzOnm7MRxTzlJUMBbxVbB7vNDVnYGb6OiZTKcH
	cFi4EQrrBok758KUPKHw7PFMwRQdpsl61IUDsUEXJn02LqTZa/M6KlSF0ttokAAMdouQ32Bg5zP
	7yZdwyaRTB2RHhOhQGysIQRQ28XDWI/Q=
X-Gm-Gg: AZFdTZfsJCHQm5fXfkgVRUiu96DpJqtm7QoTXQLbEpxxYuttWxJZ4I4axnwqhEVQk0K
	ddYQTuwaUO3t7L3nHld5JL7ewwDe0/bq1DChPZmGqaEAvBdNDBVid0OdQrNMT9zgAxd8n1BaYkQ
	f7rgR70y/8zBLXagSHTgXlWm6ktwIrBlfGIasgaYCNvJ/5rC1kMHVntsRQ5WH6eaOkLGxplFefo
	eDVU0cPVxMKfreVCv6JW8ApYcX43oVuJ4zpAfAKKfMxw79MFjgzzReyhMmwp2m7T+fx7QRXvScc
	rIW9kXJ1k0FzY+4pDfSz7tR+QT5RMx6DYveIjhors5uMD4ofXWWn/w4FW0LIi/1qrITtqnAaFlz
	uIXmpToLkab6mQq8HPvcTDy8QIiOBSj4VMtzgrTNOyCKnmRZcaqBFRmxs0t/S
X-Received: by 2002:a05:690c:60c6:b0:8b3:5969:f27a with SMTP id
 00721157ae682-8b8e4aef41emr17064707b3.6.1797829158140; Sun, 20 Dec 2026
 20:59:18 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201165508.39336-3-muchamadcoirulanwar@gmail.com> <20261220004301.57285-1-brucer42@gmail.com>
In-Reply-To: <20261220004301.57285-1-brucer42@gmail.com>
From: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
Date: Mon, 21 Dec 2026 11:59:07 +0700
X-Gm-Features: Aa3M54pat1V8ozx91cfTAUxA-qNnprmhBXU9oBrfAJnvV4yA-ElFQw0MOnKaZtc
Message-ID: <CAO26r3S=P9BD2B_-EaiYmWT5gio+7RNw30zV9s2EngAgUNhHkQ@mail.gmail.com>
Subject: Re: [RFC PATCH v8 2/4] i2c: rust: implement SMBus access via IoBackend
To: Bruce Robertson <brucer42@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
	Igor Korotin <igor.korotin@linux.dev>, Danilo Krummrich <dakr@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Alice Ryhl <aliceryhl@google.com>, 
	Mark Brown <broonie@kernel.org>, Joshua Crofts <crofts@kernel.org>, 
	Markus Probst <markus.probst@posteo.de>, Shuai Liu <847807867@qq.com>, linux-iio@vger.kernel.org, 
	linux-i2c@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	driver-core@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, 20 Dec 2026 at 07:43, Bruce Robertson <brucer42@gmail.com> wrote:
> So the write side works for a second driver.
>
> The driver also needs the new Sync impl for I2cClient<Bound>: it
> keeps a &I2cClient<Bound> in its driver data for the property
> callbacks, and with that impl removed the build fails with E0277,
> since Data must be Send.

...

> For patches 1/4 and 2/4:
>
> Tested-by: Bruce Robertson <brucer42@gmail.com>

Thanks Bruce for testing this with the SMB347 driver, confirming
the write path and the `Sync` impl for `I2cClient<Bound>`. I'll
include your Tested-by tag on Patches 1 and 2 in v9.

Thanks,
Coirul
