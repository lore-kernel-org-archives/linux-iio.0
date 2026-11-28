Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795902582;
	b=Ouyh/sp52yqTVb9TOgLaFGJ2khc6i1LEKPZh4LslgdvpYx29M9MzccuSNWr40J8gszl3
	 GOeMSD6k86l16lG6DiaAdV3+2OMS1iO/5LKgJR8qie1HjMqoWL9nN1DguseWKfrMJl8ZF
	 5R1ebecP9jzzkbnX0TDTWUMOEcFuV6yEKN9Ug8ICZ6fnF0/uV4dQe9xQJOaWhjrZkOTMg
	 iaX3pDl38nhOYhJwvHl4Uh9Srl5zUnvpntqTyoOmE23Wfm5Xv7kJp2RRE4alRDbonu9GH
	 9Q1xBHMvIzzwyIh0dP9QLZfs57oIDrCTgGei3QdeE9vYInx1bN12tINa4nihPhUWChQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795902582;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=gq+gsmXSYd+Yi+k0EBArvC+ZT8nOf2Uguf36KCUwdfs=;
	b=IBpOiPmbORz4j7wEi+ocO5r0t+4K53acEHDSXAFYIkKh5f7gXjqTQt2uPn1d94vGVyzP
	 7U3z1aHj9jDKv70E9soYMNCPHuDFkxZsggAvfm/3aXC8oJQGVAAjKZk9pdNiRM6U4sNqZ
	 rzG5unTzAd1dcChHVtzc5ZXhxSeZWikk+6etXDqKsDgFL9O5e6qi1KpANx4/ukeZoROCR
	 MzSYCszNPzXqevnuqIwgp34w3g7qljOGZdr993oaU76PpZkWEyLlsvj+fVWsumOD/xCdU
	 Ta+q379b3mh0+894GhukpSdSUr1YGYMtQZIotjNZjeLK9eu2/+lDdwSoDrbVCRk3JFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gQcf+qmx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E17C8606A31C;
	Sat, 28 Nov 2026 21:49:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gQcf+qmx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 200A91F00893;
	Sat, 28 Nov 2026 21:49:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795902581;
	bh=gq+gsmXSYd+Yi+k0EBArvC+ZT8nOf2Uguf36KCUwdfs=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=gQcf+qmx3jXLoMzPngZesgFPIbkL+uXYSwbp2IURjavGqx4tSXRYusxoB10n+bns4
	 xrbyIrcjwIAqAidwlIckvi2u8y2j+iIzQStWxjbzMOkQTIhEA3TLRi9bv5FrkCJ/sg
	 ewKaVf/ydAv2jIToUOQzCdBroJjLYzG3uyx6uuBHhdmPq+dgsre7QUPxIG5HCsKyZW
	 CmD+pwUzTr8rrzPqm4RbjEsWaA0M2wswV6SgBRMu5LnHan6K9CvqDHPN1yoczClYIA
	 qYxRTwyE6Zki/sz2XOUAqvIdbkGS2R3rIYoB5DQNaSuCfD1vhLh9wc1T8KzZy8fEke
	 ruE6IMbZxkkqA==
Date: Sat, 28 Nov 2026 21:49:33 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Joshua Crofts <crofts@kernel.org>
Cc: radu.sabau@analog.com, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>,
 Michael Hennerich <Michael.Hennerich@analog.com>, David Lechner
 <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>, Ramona
 Gradinariu <ramona.bolboaca13@gmail.com>, linux-iio@vger.kernel.org,
 linux@analog.com, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/7] iio: imu: adis16475: Use the reset timeouts of the
 ADIS1657x
Message-ID: <20261128214933.4e098ef0@jic23-hlaptop>
In-Reply-To: <6d598970-107f-4ec9-919f-13ce99f3ed0f@kernel.org>
References: <20261123-adis-fifo-v1-0-f6ad9e493e19@analog.com>
	<20261123-adis-fifo-v1-1-f6ad9e493e19@analog.com>
	<6d598970-107f-4ec9-919f-13ce99f3ed0f@kernel.org>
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

On Thu, 26 Nov 2026 14:34:04 +0100
Joshua Crofts <crofts@kernel.org> wrote:

> On 23-Nov-26 14:25, Radu Sabau via B4 Relay wrote:
> > From: Radu Sabau <radu.sabau@analog.com>
> > 
> > The ADIS1657x variants share the timeouts of the ADIS1647x parts, which
> > wait 200 ms after a reset. The ADIS1657x datasheets give a longer
> > recovery: about 275 ms after a hardware reset, 241 ms after a software
> > reset and 282 ms from power on.
> > 
> > Reading the product ID right after the shorter wait returns 0 on an
> > ADIS16577-2, so the warning about a product ID mismatch is printed, and
> > the registers written while the part is still starting up are lost. This
> > includes the FIFO control bits written at probe (watermark pin polarity
> > and enable, and the overflow behaviour), so the watermark pin is never
> > driven and the FIFO does not behave as configured.
> > 
> > Give the ADIS1657x variants their own timeouts, a bit above the typical
> > values from the datasheet.
> > 
> > Fixes: f95920baa066 ("drivers: iio: imu: Add support for adis1657x family")
> > Signed-off-by: Radu Sabau <radu.sabau@analog.com>
> > ---  
> Reviewed-by: Joshua Crofts <crofts@kernel.org>
> 
Applied this one to the testing branch of iio.git and marked it for stable.
Note that means v2 will need to have appropriate markings in the cover letter
for sashiko to find that patch if it stops the others applying.
b4 does a good job of generating those markings and I understand Sashiko
now understands those.

Thanks,

Jonathan


