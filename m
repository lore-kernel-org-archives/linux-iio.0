Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796517511;
	b=bzX3n1a1DPz+AWJCRNYvmeSmtZ3AHSdrULKi8jgiKPn4t/tOMPBT7CNtK8NDYDQpOHXF
	 pGpDe32QQ8HveZEfG0Z4UPvojerDLYfft4cY7hB8KhYW6q6GD/cOatE6Np5G4QN3KZ+/n
	 +UUgzrZvB149t60cBGa5r6bBCyPilXoejW9J0gD4XLJVdx1vEjSS/4w8l6pClvKwHbhlF
	 JUzqlvo4eJKI5AWsoCLC8qyKMp+AbqC99Q/sq2SrAvYjxCz3jwBKFhjaoMG8Byit1LAlr
	 vEY/GjJNagbAYkrpUEONw40DYAnbkYFruCWCQnUkrya525Gy4lmQu8O6+1rIN9bWFjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796517511;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=V+qtN114yiPpjGKTCe2Ls5vPCikqO9p0xpygJqXGGlg=;
	b=EpuGLijO7BpGh1Dib9FAraN3yqrMtuwxk2TqxwKRaOTz/08LHRK9QKKeNoodWTVeyE5a
	 sqrXg1QHEl3qZaIS2lM6pcGoZtpi1sy3AY8VnUTnidikr6dFVafj9Q+1TL6QdsgsKNedw
	 S3A17YHmf24ciFMhu3Zexfa96aQnZmHpKXX/sYdVnJzNMnhTqriEirJBNZgD4wG4nzlQZ
	 wiZyfsZA6m65KWriIxFKB9KEyRhwCOP4uJKXWnD1HLPhQh82d2Kzk+P8jr3FwOYRSI61o
	 LlSQIRL+SXopnTo8+LyR7B7S/6FDdO7BhII4hA+YDDRD4tofQ2MCi3h13iwMK9HlFhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kLtvDMei;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72350606A31F;
	Sun,  6 Dec 2026 00:38:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kLtvDMei
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CAE871F0093B;
	Sun,  6 Dec 2026 00:38:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796517511;
	bh=V+qtN114yiPpjGKTCe2Ls5vPCikqO9p0xpygJqXGGlg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=kLtvDMeiWDS2CKOA99iEwJJuCfxbMZV+UHvAjAoWJZWUhWjOzKW26IUfHTaNrL1hl
	 h1+cpSguNUjKQTdGZ/WDyqJQpcQumezvrsAKYpgyJlNN0gzRNr2ZL07UII1A3DqX+q
	 0dWNei2udTkYtZSrhu5TWmLphM8+cV6w5ripNqX4y1qQ6xlxRcE3GiRBwI0eTjYIAt
	 npYfdT+Lqs2r/Xs4QOMSXxH9CHE1ZcGiDhJ5Y0hsd5jI5J1qbRb0S8f/ePs5XfWoTr
	 rWEx1kfrp0LpGyOl6ZBOC7A3m+LVWIH6rnar7brQsRga5ERX4QCw0sfLcErAb7p8Ig
	 lM1EL/oCE/hLA==
Date: Sun, 6 Dec 2026 00:38:23 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Donggeun Yoo <donggeunyoo.kernel@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, David Lechner <dlechner@baylibre.com>,
 Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko
 <andy@kernel.org>, linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: iio: proximity: Add ST STHS34PF80
 infrared sensor
Message-ID: <20261206003823.6fbfa424@jic23-hlaptop>
In-Reply-To: <20261203005055.26666-2-donggeunyoo.kernel@gmail.com>
References: <20261203005055.26666-1-donggeunyoo.kernel@gmail.com>
	<20261203005055.26666-2-donggeunyoo.kernel@gmail.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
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

On Thu,  3 Dec 2026 09:50:54 +0900
Donggeun Yoo <donggeunyoo.kernel@gmail.com> wrote:

> The STHS34PF80 is an infrared sensor for presence and motion detection.
> It has an I2C and a 3-wire SPI interface, an optional interrupt output
> and a single supply, vdd.
> 
> Datasheet: https://www.st.com/resource/en/datasheet/sths34pf80.pdf
> Assisted-by: LLM

Convention on this changed again recently.  Now just add a note on how
you used the LLM, either below the --- or in the cover letter.
We no longer want a record in the git log.

> Signed-off-by: Donggeun Yoo <donggeunyoo.kernel@gmail.com>
Other than that, this looks good to me.

Thanks,

Jonathan



