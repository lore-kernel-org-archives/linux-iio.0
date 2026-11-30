Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796049890;
	b=kfaTSN+Qof8n0EYlurYSMFquurlSebqn7pHL7XzZpJfMWMOR0v9ZMOvPpFn5SrN0e14r
	 zlvPEwqbwM9UiOstvTSvaK/0Fd20bqWKlgD9lOOLzVQoGaeD5iUPxSVnsvuIjEhZ8fJ2l
	 oQJjUNY5ZzjXpMsRTfLXh5wIIXQUXwnBMGw/juQ6ilGFdlk4a/NQ5VJKTcx2Juf7DKVY1
	 B9fZh63cwcUQ4OxEWCMPLfYcvTk3hpYiBybfHJ4ID9c2c93EdeRdEhualN9ye3h6KCKuh
	 pcVc1LgRZW6awBmMQ/o8+Qlxp3M4hkFJA8AZykCmIiw+SrwhOtLivUj3voEXze5EOrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796049890;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lU778gci+4jkH6Gcl+4BgzFhp9kcGx53khCed+Lfvco=;
	b=P8vnY7OzTet2BhWdoXSptg7HI+sXtCPgsQ69Vp7pI/DkR3UivvdVXxA2F0B33x6HXqIv
	 ueKxmG/23dXzU/Ad+2HC3EBdid99j1ubXwU15H3YdhldDXA9oHhvEwzvxx5TAehxnx5wU
	 FI7Iv5jqaUjnQEjT2ChKZSHT3PruNBi8AzNEYx/UqvUPcK+ZFOxuYi60pHqUHAmp5s0tY
	 2GNWr4spM7VEZ2POyitHQHBYpTzPlGgEuTWCsiO6bQlWE0K3brdeXK2QaSBsu9B0A9ptq
	 AACVPt5FkLODOZQhUvmsRoIeC9EnAZhbFB9hdJK7KFW4XhF82tqllwRRmAXWq2R6/Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UpKYMswg;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EFFD606A325
	for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 14:44:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EFFD606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UpKYMswg
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-386d1859e1cso4684533eec.0
        for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 06:44:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796049889; x=1796654689; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lU778gci+4jkH6Gcl+4BgzFhp9kcGx53khCed+Lfvco=;
        b=UpKYMswgItBla0K0BAyRv+U38EXDCMz+e6MSdJd+Hqf2v6rcvf1GuDiY4C2spewts7
         dWvn/yJCH+4lh0+0mqlzoxfwYGG/ORrYp9puhzmDb+ZOtD0fmjfqwxTbdY0EAYoIFtSQ
         1esoKla26vMeVXDbRSsk+2pgi60uYhzCllkfYw9q/s6/Gq84Ijb7rquNYQKWKAN7qQ/B
         Z4L92MNm63d2ZspPKRX+/aoNFmPYoe8wCE3Ur6BOlDOeSb6kQE+GsCL3BiHMmk1labaC
         XeWQd7yxzDIx8M1f6pvtRB/qpfPpqOl1OvqrOhlDM5nCv5t+NJxkeWElVEnQFHePk7iS
         ag2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796049889; x=1796654689;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lU778gci+4jkH6Gcl+4BgzFhp9kcGx53khCed+Lfvco=;
        b=qrCB/b0+n+25Oa+pQL6mybD0TllO40CM49dZCYj6Py2B0CRW8+saJBd0ruY9xquByK
         6eYXlcJEKtmQ7UIttAsdn21ccHaH8BYqOMhg98v9vb1mcHeqMefKc2ZO7s01tegnjVyF
         Gi+hQGedN2JuJz5T6vJcYo+KcLmyt2oJQUxbL4VhP7QTt1ydjqatGh5n5x/FgT73eehb
         1zLLiGQ7yHpIaGt3H6DgQXPSH8tJ+IcXIFrqigCcSyQBrn2nkBS/AUJCpcPC7qkCpNfX
         9OeehDYaBq2va0dRCaaSn52TYRGq1tcl4cWfbk6wgj/7KcXomuS2O+xKRoLlWvZU4cb1
         NXqw==
X-Forwarded-Encrypted: i=1; AL+hErHCyQzOJ3tAVkqa23jHZ7xaAEHZaIDwbvGYojx82fSeK96u9jlyqMWr/h0BP3a5fyzRUDLvPSiSprs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9NJ1g2t9HqyHuf+qeCmVg2Em9WcsL+fUsJq/Is6/bq3Ztjr8hp
	nMXr0DciT139d5cVJuf2/JWOlVeMgN4wNgy0m4TvTrjgjQ0jTCG33N0C
X-Gm-Gg: AZFdTZcetZFDh6+aMv+2OHrCpiRDAx8I7X7p+y2b5qDRVgr0f/dP5Wlm0xcuw6h27Zs
	uiBB0t4yI1NYDf2BhDaQvRcvN3f5JJ3ovWncE1KC10G++bs2ouYgr7UAH/xnT2eQEHgK+phCDBx
	Qwj9/bej3nNuwEmFYdNPRcMjqNZFS7izA96+4hwMMROQxcX2L09TEm0s6JKW+xDGKjibj1dp6zM
	7+m+4Npcg73OCaGtXaEv+Mf6K9Ej96Q/sUkt44TV9XtkGjB0YtdLvj+7H/epIlFXbM0PJQmpnta
	4fH1YNVlZ+VbEAZi9S4czI6bO0H6RfFz8kInakIxA1NYmWAUQRsLAiBzAFX08hpadIu/G+wA5vq
	nUukBJfYM3cAdQz9dw6VduAXtQoiHTSyuiF5CDKOPL4IpLgwyV/UQobwExFQqyojG6LE3ch70Kx
	9S3Ixw7cdPJF2x3B38WtI0d1IDUHDh5eXhnF2/CnaU7cb94PZKYbgvur2/lgi2346ulHOq5Jczs
	3qzZaciJ8xI+5HUX5IUJvwmaGGvduPP+TGEr79Y2bJRRsa/w9zsHbp0F533sgl+ppR92QhNGqWp
	erA7NhUyi4EsVrGNuQ8Gp2kDMo2Ps9J7UGnA5ZmbhlKq3FZD5pW+XUJhWnPBRGfPr4lzmAEvQcJ
	1UQZkdftbwUG1iIG61UcfL1vVvKlsfuP3cqXYlcHlFpkMbLZ/J2XXo0rGPIRSft9v0SrEPvyBCx
	c3rJo4B8aZpQrrQQWeXDH1a9uUAewfr9OSQQVgTPa5Kg==
X-Received: by 2002:a05:7301:5098:b0:381:5fe2:a079 with SMTP id 5a478bee46e88-3856c6b010amr33210565eec.1.1796049888863;
        Mon, 30 Nov 2026 06:44:48 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm126215591eec.11.2026.11.30.06.44.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:44:48 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Maoyi Xie <maoyixie.tju@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Ramona Gradinariu <ramona.gradinariu@analog.com>,
	Antoniu Miclaus <antoniu.miclaus@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	linux@analog.com,
	Sean Nyekjaer <sean@geanix.com>,
	linux-iio@vger.kernel.org
Subject: Re: [PATCH 0/4] iio: check more register fields used as table indices
Date: Mon, 30 Nov 2026 20:14:37 +0530
Message-ID: <20261130144438.163462-1-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130122853.2473023-1-maoyixie.tju@gmail.com>
References: <20261130122853.2473023-1-maoyixie.tju@gmail.com>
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

On Mon, Nov 30, 2026 at 08:28:49PM +0800, Maoyi Xie wrote:
> As mentioned in the cover letter of the first series [1], a few other
> IIO drivers have the same pattern. This series adds the same kind of
> check to three of them.

For the series:

Reviewed-by: Arnav Kapoor <kapoorarnav43@gmail.com>
