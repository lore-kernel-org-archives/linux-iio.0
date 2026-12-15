Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324525;
	b=XbIbeNT33YsTd5b4HfCFccgGFEZ3L4Yrpf8uLmyZnfBm8tr7Kev4hbfj3dwKHotJustm
	 1bLSGpKxaAWs8aKu8CZB4nNhb0Q+SdtDbB/r4Zv3ZvzInePDmKoIbqPNMjfAmq/pLzYNn
	 HDxJ618f/pXL02bbFO5cxYjYqK2YWD+iJLS7VMVLCHwDIg6a/EXXFlZf0BBar5NPK598V
	 75b1zM5kswBt+sn9cVDmni96V0hKyYFDwFIxbRXJLM86HvGru1D7b0MZTDGKki4sxeOCy
	 3EXlcqiFXPYSclBY3AQGqmuAyxpjBif5g/r90ix+NKvlB16jLeDcpGZboE1o8sTpmLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324525;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=qE0B3cT3NqQs56TjQ95lY9Fz8JU16LtkMLy8AsScymo=;
	b=QWys4F8L9H8QprL5cCIQ7VD6hd+vxNNnOJxgJTEkcqOYT+FSBSqPT+Cz82MgPYDCAWXi
	 sEAnJ6i5E7bkPHZ7Dskax8HOaknKVjz2eely5nix7pYdyCvGQnpKjFwgxsTGIuoCetAUO
	 ++WMDRnY6Mu2jTSvpOmkcGVQ1XFdFV+0uS+AOsOHfXwZxI3vdPOrfrJ2tsazW/xN33CMv
	 5yfbYzGuuU4GUC/7REwoD7it5Bx3ko36aHJbKinc6j6yipFOyKZv0988PTD8JobO5ml/H
	 UQm3hr5AcyolutCJ5rmgiJaaHRG6MD1ZRq/yoT0IS5auByLMgGUh+UhtZys+5VWmkDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F5Ekyh1x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3769606A332;
	Tue, 15 Dec 2026 08:48:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F5Ekyh1x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E9831F01564;
	Tue, 15 Dec 2026 08:48:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797324525;
	bh=qE0B3cT3NqQs56TjQ95lY9Fz8JU16LtkMLy8AsScymo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=F5Ekyh1xCjhD/ogmNLXT32bix3Bgs3VQbCBuvIs7X0Jg+IAlRjyly0X5WhwnvO4h1
	 JiJibT05K5ZAuo4zFMT1Z9KloUrRRD7M6VMI27FpzDaChNCHScmjRA2WRALLaPbrHQ
	 n/LuQ7fVGEnkztGLwIDyIdXarrTZHq8RQax9WRpnj7lAvMcM+QMiNCKWcpiXTtyQA/
	 EePuzRYSlw1F464vfeFAWTx3/xcGO1Glxg6mUQ4r8Kz0BxoDEHKfsdnHGa+NAWP1yq
	 5RrIlWX43v33N426QQL/4qYkmYs6/noc6mg4GKqe1nUZlPnVAgQkmk6N/yXquRhEWa
	 YiIGZDm9ul/xA==
Message-ID: <a63b21f8-e42a-4240-8632-7fad3ad97d4b@kernel.org>
Date: Tue, 15 Dec 2026 09:48:39 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH] iio: pressure: rohm-bm1390: Fix temperature reads
To: Matti Vaittinen <mazziesaccount@gmail.com>,
 Matti Vaittinen <matti.vaittinen@fi.rohmeurope.com>,
 Matti Vaittinen <matti.vaittinen@linux.dev>
Cc: Jonathan Cameron <jic23@kernel.org>, David Lechner
 <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <95d8349bc0f3bfc5c07eaeeb20b16e4b759e9e02.1797318760.git.mazziesaccount@gmail.com>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <95d8349bc0f3bfc5c07eaeeb20b16e4b759e9e02.1797318760.git.mazziesaccount@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 15-Dec-26 8:15, Matti Vaittinen wrote:
> From: Matti Vaittinen <mazziesaccount@gmail.com>
> 
> The BM1390 data-sheet says that the temperature value is a signed two's
> complement in the two consecutive 8-bit registers. This is also what the
> scan-info in driver shows.
> 
> The single-shot raw-read treats the register value as __be16, which is
> unsigned. This is then byte-swapped to host endianess (if needed), and
> stored to an int. Storing the unsigned __be16 to a signed int does not
> do sign extension because __be16 is unsigned, resulting negative
> temperature values to be returned as large positive values.
> 
> This problem is present only for raw_reads of negative temperatures.
> Buffered reads store data to 16-bit buffer, and correctly mark it
> signed for the user-space to handle. Also, all positive temperatures
> from single-shot reads are correctly returned.
> 
> Fix the raw-reads of negative temperatures by casting the 16-bit
> unsigned data to signed before it gets assigned to int.
> 
> Fixes: 81ca5979b6ed ("iio: pressure: Support ROHM BU1390")
> Signed-off-by: Matti Vaittinen <mazziesaccount@gmail.com>
> 
> ---

Reviewed-by: Joshua Crofts <crofts@kernel.org>

-- 
Kind regards,
Joshua Crofts

