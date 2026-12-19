Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797674112;
	b=rPeD2fgmm7wAgZuoKwvrS8OTg15OsXgALlFyrfGAAD4szAZ6yBMVmACEGs3vZ7iHDAnz
	 7XMYoZwEMulFYeuKaYwXBgBXQIIvaEm/iHIciDJWXREsFVFGCSAQAqcrBlX5HXziZ0Ceu
	 mZO4EEsdl6VV77QkOLRgp/eIXtwia26I4hijkGoijV44ykobPvTlUpcR4qoqByKIB5FkP
	 vnVv2MV/zE/jKb+egrfHIjimVPvNrRnBjHt4V1VhywplHySGBXYSEHp1JqF9rw3RGY89L
	 MrwCkozhbDb652Ag5HANBDSEgMiI4Ev60r9fNbL4Mp6ZZcgo6uiMhABlnqwtzXfAPgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797674112;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Ovevk76ct2eDf19UwR5f7Muq/nWDOfRTOzz2OueCjBQ=;
	b=kdp3a1NBsYW6ZinAKMVOoQHUmCONLXMA3z1TDvKuOyDblXv8X0XhhhsXveVFU4FCWrJy
	 eCo2ahW7OZR4WOg3/vljf3f6dmwNgkujhI38b3+BhR2vVcfG8etyDmnc8ElfUanhuAfCB
	 L7KprnINXVDDGsUbe7mYiIP3q1EM94xDbZH/epOTLy71pq/ZYp1H8f/7ZNUIKhp46H/og
	 tA7tgXH5bz7FJEGd6g3po34gXZO/yVBiTnbufkUtfoUI5BIMJCAzwTOmzn0PxVqw9rVFC
	 BE/dOGQjXLdCZ7z6ztvjkwr2oC1PNB4cJ5e3MJvcJNl3Ofo+oW7IkDNjupLNdWGyQSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K2z4l4lw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ADAF606A32F
	for <linux-iio@vger.kernel.org>; Sat, 19 Dec 2026 09:55:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K2z4l4lw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BB7B1F000D9;
	Sat, 19 Dec 2026 09:55:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797674112;
	bh=Ovevk76ct2eDf19UwR5f7Muq/nWDOfRTOzz2OueCjBQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=K2z4l4lw6XIqdFg7Hm5Jk6MmfVxP0kzkRWbwp8Qzl3YKKKdpXGkrp6jQ01VJBGOuU
	 OGvW4G+z3uU0OaLntf7B7eTbzEpbLaaNGTNhqMia5B3w6luL2oWsagmonG2COHwv5Q
	 IjT//Uwfe99xXWUjsIpapzG3YeTrfffpKFiXnHdzjANMy0s1Gf+0ixBfgLQD7i1nUx
	 U0B4IYSiXUczcH5M0U0vtcQWTiEWDcMx6Rw/nLe8iAQY82nhvcXHFv3IDCaeDYy9Xt
	 nVbbi7BVSn9bliSF+YRy4grBZXA50wCDUgOTaooQuc38RdzUhphHdVPw1rseF/XXTc
	 g24QXG2n4xXkw==
Message-ID: <babe8148-752a-4489-9e94-e2b7d62b3a01@kernel.org>
Date: Sat, 19 Dec 2026 10:55:06 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 3/6] iio: potentiometer: max5481: Add direct header
 includes
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>,
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
 =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org
References: <20261218-b4-max5481-cleanups-v4-0-ec082fa009c0@gmail.com>
 <20261218-b4-max5481-cleanups-v4-3-ec082fa009c0@gmail.com>
 <ayXDqAgMQ6ZkTNr7@ashevche-desk.local>
 <86a374e7-3229-40fd-9bd4-0002e68e5fef@kernel.org>
 <ayZS-gkYOUmDTrdw@ashevche-desk.local>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <ayZS-gkYOUmDTrdw@ashevche-desk.local>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 19/12/2026 10:48, Andy Shevchenko wrote:
> On Sat, Dec 19, 2026 at 09:26:28AM +0100, Joshua Crofts wrote:
>> On 19/12/2026 00:37, Andy Shevchenko wrote:
>> > On Fri, Dec 18, 2026 at 08:57:53AM +0000, Oscar Alejandro Sánchez Lucero wrote:
> 
> ...
> 
>> >> +#include <linux/array_size.h>
>> >> +#include <linux/bits.h>
>> >>  #include <linux/cleanup.h>
>> > 
>> >> +#include <linux/device-id/of.h>
>> >> +#include <linux/device-id/spi.h>
>> > 
>> > No, these two should come with bus header (spi/spi.h in this case).
>> Eh, it's a matter of choice really. Uwe recommends both ways.
> 
> Hmm... OK, but then it will be really inconsistent all over the kernel.
> At least we should agree on what we require in IIO subsystem for all
> drivers.
For IIO it should be the bus header (at least IMO, I've been digging around
IWYU stuff for some time). Nevertheless I just wanted to say that if someone
wants *true* IWYU then this is acceptable as well.

-- 
Kind regards,
Joshua Crofts

