Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797220057;
	b=YO3wUjb6oWyJuAJcsJmTHNUsYuq0SKWr027S5vjxGJ7euC100O4ETJCZFUFEQcBwlHk5
	 blx0QxxXsf3kqQpDsClN0MZ0RSy7TAjg6imb+k4Ps1PSsHzLCNJeFZSoN4pW8m5JjmEMS
	 oSy3gngv2nZd9iW0ugiWQzH0kuSxugl5j22pRO9+KbGQxVc5JEQ2reqDGvEyL78o80RZ+
	 Iqqtl/50zn+7Uo8xvGpuEsbeq8dl9CZhq9OZdkUmc2OILGZla9M0E9zaL83O9/wjVvZHk
	 oAcj+C2ItCTZjh1EF24DoYKYmCPtl7VzwHND05xHt5yuAoWxTFVhaczl0qR5DOia8MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797220057;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=BT6+A6a7ILEt5FPJIShN3coDtuevqj+q6Fb4xApkMVk=;
	b=w17FMWgzxtKgH5v95xUQ+YQkqZyZN8suHjuM4wh9JanEjz6GK4a7V9orDaC0n4yVKvJM
	 ryJl/HuRHZ/+unISJNxlKbB/UB3w2glfdayMFf1rSIGvnb3KYyxdoPgGxQar/ych1xDLB
	 5kuXYLnHUTphUkb0nPOx8yyFY0c/ryw3bhV2A14LfAd3SwbJm6ydOp7+LmpvGF4J1/PEV
	 eLISBUkk/tg37+JrajKph24FsHwlxGD7V6mBLBG4AOcvcynsycdecv3ofLlbmunrC8Oav
	 jJWwqv9wGhpf2Apu1I7cJ3szuj2IfUyXy9XryLf1dKhQG7VIWv2OGdBprJmdGr/Ptrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jNnG1C+b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A3B3606A31D
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 03:47:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jNnG1C+b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C6D81F01563;
	Mon, 14 Dec 2026 03:47:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797220056;
	bh=BT6+A6a7ILEt5FPJIShN3coDtuevqj+q6Fb4xApkMVk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=jNnG1C+beFJrfWhGEjvEbRP5jgFSbxGGKDkVFeuYXwvZMWQgVjw8+fEi4mK1rkGrM
	 URrgP4I5jSpWSv2+nj3cXVTO7bg22S5Kxwv48aSkaJHmXbra+pEs3NI6Ha3FjQKRRi
	 Mt+9XDTH7QZyXdjHN57oC4F/q6k0xYhBd4Whfem9WOuErWfBsEKibH8L58gDTNWlWE
	 NzNqCKmYFwdHacjLyu2gArPF3zJMrLr1P4J7NfGFrWXh9Z+T/gJA9vA6ImSJI/WS0t
	 Gi2lytDbM3GlkY5Ri8j/1gbNrDjx0L9IEBqgHznIioXhKek+pSOg1y0m21BOrYCVtb
	 07cRAl7GRICLg==
Date: Mon, 14 Dec 2026 03:47:28 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Radu Sabau via B4 Relay <devnull+radu.sabau.analog.com@kernel.org>
Cc: radu.sabau@analog.com, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Michael Hennerich <Michael.Hennerich@analog.com>,
 linux-iio@vger.kernel.org, linux@analog.com
Subject: Re: [PATCH v2 0/6] iio: imu: adis: Use a kfifo buffer for the
 devices with a FIFO
Message-ID: <20261214034728.1e0542f7@jic23-hlaptop>
In-Reply-To: <20261208-adis-fifo-v2-0-7641a629553d@analog.com>
References: <20261208-adis-fifo-v2-0-7641a629553d@analog.com>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 08 Dec 2026 14:05:17 +0200
Radu Sabau via B4 Relay <devnull+radu.sabau.analog.com@kernel.org> wrote:

> This series follows the ADIS16607 driver, which was applied without its
> buffered capture so that the adislib part could be done first, as
> suggested in the review of that series.
> 
https://sashiko.dev/#/patchset/20261208-adis-fifo-v2-0-7641a629553d%40analog.com

I don't care about the legacy corner case of other drivers binding to
the trigger but I suppose we could shut it down as a useability improvement.

The spi dma one comes up a lot in sashiko reviews but as far as I know it
is generally fine. There may be specific controllers where it isn't.

Anyhow, bunch of stuff in that sashiko review that either needs addressing
or some replies here to say why it is wrong.

