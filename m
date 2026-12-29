Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798574916;
	b=WKNwWjwIhiBDR0wsQKqTC5g4GLIoIGVmImV7Hn4XAdJxNvvVlz+aTI4oYRbhiWkUxqE9
	 Rs+Wqed7wnTyp6grC9EatcLyUnCCxwfHHf+joaZb0cHQWUlz5n9h7Pl/i9jbXCjMAsayR
	 yiGurLAGhgYdwEHEWDCetHNDXkE5UQOXrxHAArEJfvYg3Ylxv0AxjWcmTAIL4BsC5DGnn
	 jcUlq2H7PFFdI9KsilDvyNt2a/orL+nM4Jh2q/AsDnv6mBH+dtes5iIvzbnW2ce2tGgNR
	 W2AiqK9ut4oSZJU42BqVQyMCVyPIaTRVpGutIwd9SXKzaFoO94EQAW2iRsFuY5JXkoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798574916;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=EZsq6tsZIzmTgfAux3m0JY29GTRIMrp/dFRiamBOkYE=;
	b=hWUgeE0jpA07Pt+mopwFQM8aKtJ2s78SaeGP1mc6EVPrgZ0Jows6N5LqPGLWS87x4NTD
	 5ivwtOWcK825bwylXwArvJft7Ub3Bl2vnkN0n0aTLRiYcKAlIlQGY1FRwMFwjNbVMO5GA
	 VtLWBkUjLsRg1aWByaiUTil4yNt++ug1EzZ0K1CnvCmBbFv244UGLCW42e3iU82G6l6fB
	 yrBhctGCByok0Hho/QlfIArcjq/9EOAKdR8bS9mABHRsy1iLIFoYMP7btnHdtFj0+lS7U
	 G2JRI/q+xwkMg/cPxmezpLwqz8j2WdeTaQfD4yqi1HigEgql2LdNntJ40YV+XGO3jhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=illinois.edu;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.231.133
Received: from mail-oo2-f5.google.com (mail-oo2-f5.google.com [74.125.231.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D874606A31F
	for <linux-iio@vger.kernel.org>; Tue, 29 Dec 2026 20:08:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D874606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=illinois.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-oo2-f5.google.com with SMTP id 006d021491bc7-721052c5f4cso635500eaf.0
        for <linux-iio@vger.kernel.org>; Tue, 29 Dec 2026 12:08:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798574915; x=1799179715;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EZsq6tsZIzmTgfAux3m0JY29GTRIMrp/dFRiamBOkYE=;
        b=U+ELiWjZX++weDUqvzoo26T00EEFZOjIsKjD6u2Po0C2GxGfBlB+DlY4AOzh0llUaD
         OLCJQNW1mJldWokYxYYfSk2n808gbHY5TOR2BPRC+i3/MES+STvr8UFMrqtXUaxoRxU1
         KIw904Hw9XmFgmEgqodFk57W7X14XSaLmKd4F60jIjdRb/am37r18td+AzNpXQLTFYbT
         a1L5ADbO9A5SA1q2nZ3jGQXLarzL/VMiiHm8gWYnnCizdv7a7sPtg1Pa2/6/XxPidzrY
         7uYJSjrWbplbjxhx1bvLQ4ohoGfbaAOCrOjcZcRAeAR4MBfbrBVgE+BdesjM0Qozo/ty
         7FTA==
X-Forwarded-Encrypted: i=1; AL+hErEsvrKeTa8GiPcpQNjWDmuY1XcjRF6BL2x8Jc6npI0sCXv53GR5uptXPcrS/MOYJ7BgKYLb/d5P0co=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1aHbhJkFWUrlmMhvRln4gsMq9rpgPYE8I7YsdTCW25lLe5tYs
	xNRpW56x32zHYr3bxky+VXOWtjHzCjwZ16kiYEtQ0shsuxqZvCvF17tl
X-Gm-Gg: AZFdTZfh3j1r7Si1ldCfeYpxK6l3zlnFgNWH9FIYJZnA1HDK7k9YXCETG6TeEk8CO9j
	QtYGFx4nFtThIeCWXkRKAbMTP6EBsCBcIHjPzI8FS8tdMJhU5WgWTvdyEUc9jz9OYGYtAbMqZI5
	zlgKjbmRI5T1xeLT3zVeyU5ZmY0qmXtn2Vpi1othE7rb8zh8NTQzAnAU3VUcp/854TK7uU6Kq1z
	3AX7ziwHiK0Y/XTWJDqEnuTxVLXw6qOsMT1fwjr6lOjVXtMw+lOnhWd3M5p8DZZVtvq7azNfdPK
	OWWbKnxET/DujzVVJru34UOdZe6J176ssOAcSb4Uv8CdJKwPM7RHDXSaQph59TZJ85QKcokU8gl
	4Ny3jx8Z3xLcB5fk0tgLu0Zmtqt0cKTvNLIypWkwjTh93WEZ3qycXBbOy6029jw18OYuHP5N2HE
	fmDMyv5CIf3L2lSyyFJDCDHPqwYH+ztdTJ5pImeNYUMiPRd+FAGVsAHElI7bBbLB6EeI7Yq4H43
	6IQ/cwS+L5Yhd11GwpCOlwTSspP7KSGOHJYRW+qpl7bTWx6a4Wz9N9BRQ9fU2x2mHURsG0SOyF4
	I5wbuObXfdDK0muBm1QxQTbZMndrKSEYg+RhOeumy1r3j5w=
X-Received: by 2002:a05:6820:c746:b0:732:7e75:95c8 with SMTP id 006d021491bc7-73ac7ca3946mr12688320eaf.72.1798574915075;
        Tue, 29 Dec 2026 12:08:35 -0800 (PST)
Received: from ise-boba ([2620:0:e00:550a:b0ab:c4ce:e76b:15fa])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6a4bff4esm23431291eaf.10.2026.12.29.12.08.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:08:34 -0800 (PST)
From: Weidong Wang <weidongw@illinois.edu>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Daniel Baluta <daniel.baluta@nxp.com>,
	linux-iio@vger.kernel.org
Subject: Re: [PATCH] iio: light: rpr0521: Drop runtime PM reference on enable failure
Date: Tue, 29 Dec 2026 14:08:33 -0600
Message-ID: <20261229200833.2036399-1-weidongw@illinois.edu>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229114344.349d8ae3@jic23-hlaptop>
References: <20261229114344.349d8ae3@jic23-hlaptop>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue, 29 Dec 2026 11:43:44 +0000, Jonathan Cameron wrote:
> I've applied this but for some reason I haven't figured out it wouldn't
> apply automatically so I did it by hand.

Thanks. It was my base: the patch was made on 440601bacbd6, which does
not have 1db85726b2e8 ("iio: light: rpr0521: Discard
pm_runtime_put_autosuspend() return values"). That commit reworked the
start of rpr0521_set_power_state(), so the context did not match. What
you applied is the same change. I will base on fixes-togreg-for-7.5
from now on.

Weidong
