Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798721623;
	b=ofxaSnx8cFrxglEQXoHLfJ3425lF/1sYJ5PfFObDuwFOqddA7FRjT+TocdPGTky3FFBY
	 aupf3daMVV1RBr25Nwc2MtFAxFwe/qM8QNTH4NroEg3JM0PxYfxt1qnvy2L6x4XfdnYkG
	 idM8Lgp/EEFfhmqtYkLUnzcX7NyKl0NL60j2egHmPh8RW3SpSttHdZyQjhiNP/DtPMs8d
	 oEFx7b3Tg+Viay+p3JOn1L1C7zzOl4jjbj3u0g1tXqL7hjonBRicWLdJduovaL1dBgjON
	 Ktn6OFOAaluF34mwQsUKDAo57O8BgtULs1fNxnKv1wdR9bMneJ6gQ4vtFI1RQYSDAwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798721623;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=tQHwHcT6T5gorQsqb3F8dy64ABB5iHcbVpVT0S/pl/s=;
	b=2T2VGit5D7cIaEoHa+4NV8DusuE5Tb5ofKuEsSAQ5dcQANJGvT+it+PPUQWORoXD5TMP
	 9426ZzniThvtiMZjbuTdWCzEd9FA8rA4zrstF8bJBlmKTesocgMSYK9mvjnuklgyXfuy1
	 7rXsUHVV2oBQWo1xY77WDQ1YjEd6mma24SnMSD5yFR/aMhTo4K9G536bYTLWaWY4bU33W
	 BWjfCuQ9H7AGQKjJ+/UYTlamGPYiTGF9InJmq2/hF1C/lZRcKai5vht7Iz0G3eXGXcpHE
	 hBTkM0ltEKMhmIQLBeJnK9tLZDRFM41tOnZv8IS9s59KUziaiyTzbhnLNtQBCy4AnSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mI1sJH9r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67A8D606A31F
	for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 12:53:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mI1sJH9r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67F121F000DB;
	Thu, 31 Dec 2026 12:53:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798721623;
	bh=tQHwHcT6T5gorQsqb3F8dy64ABB5iHcbVpVT0S/pl/s=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=mI1sJH9rRLh8ZIJ46mhn+NSi1X4mwCB96YQRg2mMVRVu8TCojX8pH5pfxOf2MJR53
	 giKthuKy6CRANAEyjY4yvZixReUYudCGDhDFMvnE0fqaXbUgAa2Xbuu6Jhu8Mt/fmz
	 cvjHgjptNGQwq3ky/IUEzGTt4P+vUUt/WrdtXGVDoSAkz9/GKJo+STLxg5rQO2fYs7
	 9j26RLBnTd3EcF8dZs9FOzPi+iPo9+4RdBA6vII8EgVOGQCFJRXPLleRUNIttFmfUo
	 KAJHH7ikt1IVisMikxB91DKj8ujfkSD3eVnD0QkuXTLWkPzHliWlPGBxsWdRjryv96
	 mRs8lAI9rrS5w==
Date: Thu, 31 Dec 2026 12:53:36 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Bayram =?UTF-8?B?R8O2aw==?= <bayramgokdev@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Rui Miguel Silva
 <rmfrfs@gmail.com>, linux-iio@vger.kernel.org
Subject: Re: [PATCH 1/6] iio: gyro: fxas21002c: Fix selection of the
 full-scale range
Message-ID: <20261231125336.15268b2b@jic23-hlaptop>
In-Reply-To: <20261230201012.1070-2-bayramgokdev@gmail.com>
References: <20261230201012.1070-1-bayramgokdev@gmail.com>
	<20261230201012.1070-2-bayramgokdev@gmail.com>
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

On Wed, 30 Dec 2026 23:10:06 +0300
Bayram G=C3=B6k <bayramgokdev@gmail.com> wrote:

> fxas21002c_range_value_from_fs() returns the index in the range table as
> the value of CTRL_REG0[FS]. The first entry of that table, 4000 dps, is
> only reachable with CTRL_REG3[FS_DOUBLE] set, so with FS_DOUBLE cleared
> the field value is one less than the index. The read path takes this into
> account, the write path does not.

When referring to the read path I would explicitly call out
fxas21002c_range_fs_from_value() as it is easy to compare the two functions=
 and
see the mismatch.

>=20
> As a result, asking for 2000, 1000 or 500 dps selects 1000, 500 or
> 250 dps. Asking for 250 dps writes 4 to a two bit field, which selects
> 2000 dps.
>=20
> Return the index minus one when FS_DOUBLE is not used.
>=20
> The problem was found, the fix written and the checks done with the
> assistance of the AI coding assistant Claude Opus 5.6 (Anthropic, model
> claude-opus-5-6), operating as Claude Code under developer supervision
> and review. The field values were checked against the data sheet and the
> selection logic was run in a small user space program. Build tested
> only, no hardware was available.

All this information either belongs in the cover letter or below the ---
We don't want detailed info on use of LLMs in the commit log where it
is effectively noise.

Hopefully someone can sanity check this on the actual hardware.
Your logic seems correct.

Jonathan

>=20
> Fixes: a0701b6263ae ("iio: gyro: add core driver for fxas21002c")
> Signed-off-by: Bayram G=C3=B6k <bayramgokdev@gmail.com>
> ---
>  drivers/iio/gyro/fxas21002c_core.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/iio/gyro/fxas21002c_core.c b/drivers/iio/gyro/fxas21=
002c_core.c
> index c2feac450..b48dd886e 100644
> --- a/drivers/iio/gyro/fxas21002c_core.c
> +++ b/drivers/iio/gyro/fxas21002c_core.c
> @@ -278,7 +278,8 @@ static int fxas21002c_range_value_from_fs(struct fxas=
21002c_data *data,
>  	if (ret < 0)
>  		return ret;
> =20
> -	return i;
> +	/* The first entry of the table is only reachable with FS_DOUBLE set */
> +	return fs_double ? i : i - 1;
>  }
> =20
>  static int fxas21002c_mode_get(struct fxas21002c_data *data)

