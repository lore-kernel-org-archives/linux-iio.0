Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782021;
	b=as4dpH3HzGmSrjgJ1yE7CleastDBoPEyrhmUQnHE74ys8jlRuk1HkEAEHvbZi9LEYfpX
	 9QvOxMQVPmqouUFrBcMxhO4J03SJwKqgtmjJmBPdwgsm9Y3BHk8wXb6H+6V+N4gf09gri
	 b6dkXvaXpyIf1jUtu9nyTYtY6hFUxMwOJk5pHzNAI+afKNegbpW4GkYS4GWmsy2Rvw2GL
	 ar7pxArvelb1Ej8TA+zwVJew8O0MmhDXAQJvlUDhu6fDUJHx6tQbGZC0Mun7IAaYF+nbL
	 oHjCDThmVbDXNqv0MGWdJli+FLEZXYcUAQ5cnhQk0SjL5aDWwbDRXv3jG0h8VLy7rkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782021;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=a73+I0qj4ZGwRr/qbhLf367+3ZU/xDAcAgP2mvdXyDU=;
	b=qQ6dJovnYJuRKzFcvTagW3kXOSRnJaqaWdPVUKqcdRtNG/RhzrjEiFSmhKP/ts43dKS3
	 VgM1/VCOCoNZCuNDN2mDcW68wAd7qEjjY+V+3VHcPrLUnw31x17dTLUpa8TYHSDF/JWHE
	 aOzg95hDHTCGWosdYfyTfh53Ta/D5/PkfyVV7DAv34wIQdJGK8/7mIE/0RtVT1W7ED1GO
	 Dz+9FZcLlLZGDZJ3nMRxSBvv3r7gb1gT0unWFn7Nh99sd9VnvN+3qnI/mDViHNKJrWSbK
	 gjGPqTxhhMoJsfTjcnfGL867jGyBCCDs7wiRiJT3wCpPboZv5W/wRZ0JxN6MIS21U+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XvTnmWbE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88FD8606A31A;
	Sun, 20 Dec 2026 15:53:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XvTnmWbE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64B521F000D9;
	Sun, 20 Dec 2026 15:53:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797782021;
	bh=a73+I0qj4ZGwRr/qbhLf367+3ZU/xDAcAgP2mvdXyDU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=XvTnmWbEl6MRgZjosVuqU7qEgvdDDzKAKtaoJeah5u/CSyYSV3GZ2kwQaiPrloRTk
	 wLCXe/DMlrqr8MaF775W9ag5RW8ajykwteY/XVlOWcEvb7TXySql1MOs5JwFTlnInl
	 3IZ0fnV9FkAWsJKGqTOn9UZ+4+SQ4XMfv6Wm0ECRIHLOIQcUa1VjNrZ+unLtqsMeeE
	 2u+mQCon55+UcQbgodiFvCFJWefo6WcVaEzAzc+Y8vEq20t94F2FQR36WfOaHhhWyO
	 0p5mLiix+RQxb5xB/zub/QeuzuPkb176brXbEPzZzCi4yUsyO0GtkA6JmygGftz0e0
	 zIF9NvbZzfd/g==
Date: Sun, 20 Dec 2026 15:53:30 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Janani Sunil <janani.sunil@analog.com>
Cc: Marcelo Schmitt <marcelo.schmitt@analog.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Michael Hennerich <Michael.Hennerich@analog.com>,
 David Lechner <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Ana-Maria Cusco
 <ana-maria.cusco@analog.com>, Conor Dooley <conor.dooley@microchip.com>,
 <linux-iio@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux@analog.com>, <devicetree@vger.kernel.org>, Janani Sunil
 <jananisunil.dev@gmail.com>
Subject: Re: [PATCH v3 14/21] iio: adc: ad4170-4: Require equal chopped
 excitation currents
Message-ID: <20261220155330.1cdf8e61@jic23-hlaptop>
In-Reply-To: <20261218-ad419x-release-v3-14-8c0cc98464b5@analog.com>
References: <20261218-ad419x-release-v3-0-8c0cc98464b5@analog.com>
	<20261218-ad419x-release-v3-14-8c0cc98464b5@analog.com>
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

On Fri, 18 Dec 2026 16:10:34 +0100
Janani Sunil <janani.sunil@analog.com> wrote:

> Excitation current chopping periodically swaps the output pins of a
> pair of current sources, which the datasheets state requires both
> currents to have the same value. The driver enables chopping without
> checking the currents, so a pair with an omitted, zero, or different
> current is accepted and chopped. It also accepts three excitation
> sources, of which only the first pair can be chopped.
> 
> Reject current chopping unless it uses two or four excitation sources
> and both currents of each chopped pair are nonzero and equal.
> 
> Fixes: 6098df897d13 ("iio: adc: ad4170-4: Add support for weigh scale, thermocouple, and RTD sens")
> Signed-off-by: Janani Sunil <janani.sunil@analog.com>
Applied.
