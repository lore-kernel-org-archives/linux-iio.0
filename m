Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797668794;
	b=niYKY7jVHTKqf8ux1ENKFAAnTgwYAfYDnwA4/TOhVdcmZPcp9a52p46w67zVqx+h1TRZ
	 Gj/ayY9NUO6arowSUN1o7B9Luqx5uLcOeNUBzA64QeyD6imNm+uj5F83UtoKDpYQTDWT2
	 NyRb4R56+Z1Ni2YcWsFWs7NDtg2+8wecaBn2E/ESkblh/PeZWOqtz2KbJTwfY9TfdqXfS
	 o3CRwssApfSFlOMyJOpjOyVbI74c0HjUrrPBHWpUBVBf9eqLOXEPdINboQDhGfssIQFDo
	 iPasXztor4/8CMCLN4G80C74F6MZO9vWAIkSuSQ23M+FQy/+7XkFuBHbV9KqQ/0ebvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797668794;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Jvv9zMj1TBi6h1cWc6tjuDyRbVOM6n4jEh5NUzMJRW0=;
	b=FIjvM+OI46cUh8dDqBjoh0wqynopbgFF+URiwe9GHolY8sqv1uDunqnTCYqTcPdvFe8y
	 91mf7hmj8b/FwNaIayQJJFMYGUqDiq6KZDGOHp2DQpa6gyrSaH4ojWWwQjvQotmD+/YXN
	 OXr47Qs39ClzUk9pHI7jQqZgCYiaXPYn4SJuOdfOjErDmjzd3mgW7i0rnYU5bH39sBTHy
	 JVyUmZydvl6wPeGkPcwsg1RXuMx67F0LLt7zw8uq3QL2hefjaIYpZZELHHvc6wFutPRDr
	 9haB26/6knhltLsfWL0pigmB85SLjpHdgLa4YoBBtEHXmEyhpB7dBE1aoIPVrFTfQAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="A/aOH49u";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09A92606A32F
	for <linux-iio@vger.kernel.org>; Sat, 19 Dec 2026 08:26:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A/aOH49u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31FA11F000D9;
	Sat, 19 Dec 2026 08:26:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797668793;
	bh=Jvv9zMj1TBi6h1cWc6tjuDyRbVOM6n4jEh5NUzMJRW0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=A/aOH49u/iRzBXVABXw2/BipMlCOP09elfGeNyMBdRWsF3CSH9WI3hMW8FgjvQyim
	 7b9BJ07ZP3BSeziPAdcm/ClxEl7Nom/uqM6vSTvidykKt2l44nP3g50/vXQ/yTxziD
	 wWl7nXL/JPm7K+BwC3CjCGSZx0iLnfzY2+ZGZdIYKci+lWtZ4bfDNvoBfPWzmInsTl
	 YKLlx7kQF1rSH4MRYIgenVZcboAwgdznele5OYLWvsVpI0ibYqQoD5rXlVEPg6zbIv
	 BKYQr7olxswNRpKnw3Xx/sumDrqek6JLmPysTM2jXzNhaYf8/7LdvJgFPEq0KYvZEe
	 TPAVxkVTKRFfQ==
Message-ID: <86a374e7-3229-40fd-9bd4-0002e68e5fef@kernel.org>
Date: Sat, 19 Dec 2026 09:26:28 +0100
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
To: Andy Shevchenko <andriy.shevchenko@intel.com>,
 =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>, David Lechner
 <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org
References: <20261218-b4-max5481-cleanups-v4-0-ec082fa009c0@gmail.com>
 <20261218-b4-max5481-cleanups-v4-3-ec082fa009c0@gmail.com>
 <ayXDqAgMQ6ZkTNr7@ashevche-desk.local>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <ayXDqAgMQ6ZkTNr7@ashevche-desk.local>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 19/12/2026 00:37, Andy Shevchenko wrote:
> On Fri, Dec 18, 2026 at 08:57:53AM +0000, Oscar Alejandro Sánchez Lucero wrote:
>> Include headers for macros, error codes, integer types, and OF/SPI ID
>> structs used directly in this driver, and drop the unused sysfs header.
> 
> ...
> 
>> +#include <linux/array_size.h>
>> +#include <linux/bits.h>
>>  #include <linux/cleanup.h>
> 
>> +#include <linux/device-id/of.h>
>> +#include <linux/device-id/spi.h>
> 
> No, these two should come with bus header (spi/spi.h in this case).
Eh, it's a matter of choice really. Uwe recommends both ways.

-- 
Kind regards,
Joshua Crofts

