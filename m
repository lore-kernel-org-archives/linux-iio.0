Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798482185;
	b=cHyuA0z2Ura4vGy4k8pvXLeGQIRv6KnCt5qVy6E5Q4yf17bX07e4LHRIgfcm5Fm8bDDg
	 8rawpX8k2TI1xqTRXWJ3szGtFfQ84xcIWq1mr+s/MQ/ir/siIDTLl7exBY+B+b9ElFPBj
	 gHlT3kxY1U11t2LfZsEoylpp946DHCnxAGT9OCOoLRXI/GmGq8jDbqK9dWmlDDeildhsl
	 cWsSUg9KlUw0i/XB340P6vswymAIhkW1mKXf9qn+aHiF48qKgJpcRP3qkbYPRITAXD4Rf
	 UJHrKsdRngt3MKPgHLMhqSbF5CVx3BZQsNc1GzEX5y6ZoH2bIRCZ//5mGtSK7Ru0vpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798482185;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=8MfTSpA4f8KwH0JAQENPu2Q/oM5893kd57t6ystxJlg=;
	b=GPartp/17WXydbNt42++CKezzy7ZI9Vit/FJqe4HQI9vjX6QnkGAsdoFNVTPpNnsnYvg
	 r+NURMCzra+o43I6Mkzyd/skweS4GrZ6yMirjScfdSXixPyVXk9EvQAYOGEM4109lJS+O
	 l5T7MDEm3ougvv83+/2B+82qmrQMdXN5ZnKpYlbPPN1tzksj6R5XARCEMFSZx3yNRoXY2
	 Nn3ibWXxyfuOAQ6c9IHEKBC/Cim8xs7YUZ748hP22X4OGp3i4HacwpXWF4+zqrLoKtm4W
	 dV822OX95klZ2YGfw5yJdxDxeW2Pemp7PWoZH7nkUYReuZ7ubXgOqG40nlKXLM/eXJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CXNFIAit;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 701DC606A31F;
	Mon, 28 Dec 2026 18:23:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CXNFIAit
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 575D71F000D9;
	Mon, 28 Dec 2026 18:23:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798482185;
	bh=8MfTSpA4f8KwH0JAQENPu2Q/oM5893kd57t6ystxJlg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=CXNFIAitctkalN0bZXsbr3p2WAVYPTu5a+8ebK92uNtgz+OeThQDXc9PhSbR0J/2b
	 VC80hYaaYQa71a5XKC3aUsGFWR1q9I6XKue7WwlpMIm1qgGbJbL5Sb45Y8JkKO2mYK
	 pVx3htecUTFN/ROTwknDDQluSF+IKyr/fcr7Sq92HcFnYmLN7dZX9GkSCe8YdJelXD
	 ayx0HK7USR18fTWgIpRZBqFLEwufS42YxrjQiX+nbjUzttipMg9jN7HQQmKqvGW96m
	 4X7tQlTEdy9u1crbqlolfII6nfteS0A6DduSl1/8FxkpmQm8nOI3qEVeYBWj9w9X64
	 KzKfvzieAVZkQ==
Date: Mon, 28 Dec 2026 18:22:56 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Stefan Popa <stefan.popa@analog.com>
Cc: <dlechner@baylibre.com>, <nuno.sa@analog.com>, <andy@kernel.org>,
 <ciprian.hegbeli@analog.com>, <linux-iio@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2 1/2] iio: adc: max40080: sign-extend the voltage
 reading
Message-ID: <20261228182256.49e87913@jic23-hlaptop>
In-Reply-To: <20261222075220.294452-2-stefan.popa@analog.com>
References: <20261222075220.294452-1-stefan.popa@analog.com>
	<20261222075220.294452-2-stefan.popa@analog.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Tue, 22 Dec 2026 09:52:19 +0200
Stefan Popa <stefan.popa@analog.com> wrote:

> The voltage in the current/voltage word is two's complement with its
> sign in bit 28, like the current. The driver only takes the 12
> magnitude bits, so a slightly negative reading, which the offset and
> the noise give when the monitored rail is at 0 V, is reported as a code
> near 4095, about 37.5 V.
>=20
> With the rail off, 60 consecutive readings gave the codes 0 to 4 and
> 4091 to 4095 and nothing in between. With this change the same input
> reads -6 to 6.
>=20
> Take the sign bit into account.
>=20
> Fixes: 309bd0104163 ("iio: adc: add MAX40080 current-sense amplifier driv=
er")
> Signed-off-by: Stefan Popa <stefan.popa@analog.com>
> Reviewed-by: Nuno S=C3=A1 <nuno.sa@analog.com>
Applied this one to the temporary fixes-togreg-for-7.5 branch.

Fingers crossed the other one isn't dependent on it and can go in parallel.
