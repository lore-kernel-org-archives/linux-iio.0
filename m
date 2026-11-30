Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796027008;
	b=kswW5cqQsQC0uyKQKBM/PnrMoUH+JjyuTpG9P+BnfKS9WppQ0ig+p8aUjg+zKWEm6JOu
	 drtSLH+AWDfcav/BxsIyXDczLYaZmRbZxvqXTDRyjIl+A0nsBcW9CiYhe2+8gFU378xu9
	 LjqW472/xywCs/S75jZWW8lVEDlrAO7exkhopJhW2SSElnTNQfFKxhVYgE6noZoA2q/Mw
	 GNTi/ToNoGDWf6K1iYotUOqyI7lXyJhZ/GrQctFUNCJoVyMNZR0gKt9WKWw+xKn/Tf9PN
	 tUgT8tlb2CsxOX99SHeqVCouZwKsYmYUUInHDwlHrGR+N4tYpDdWbvhGdm5FqWkLtLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027008;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=cRlsaj9/Ctli6YdKJaTXpLculzYjJGfDUh0pY3EG2RE=;
	b=S/3NDXdivAaMniibtACE3qyB1mPMlE+24oZptmveE2c41PJkTqJWjhb+4ILc/873Gxg6
	 n+Q13B1cS85GnapysU/KwOzvW/6OPy9v9UaFfk7XfNeGQCkEEt+AW5c3yQidE8r9PkAQ9
	 hyH9UzyAlnX/r5gA8C61QjIh1ZLFR5dlDog9OagAOKNz0SYJcJ3gGHPcvym6rrcffqWg3
	 LdBT+8S4IC59LWHWIvEn9WFAR4DfOZC9AmPc07ZuRIPBlqiiTEkZGAaHfHT7AmwT0RgX0
	 EFKDk57pet6wLq7ujLN32dKAUtA+cQcYM9BsjlDm2bqA+pYHwBnsc9osLKByZN8lhNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WczZw5wu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C266E606A33B;
	Mon, 30 Nov 2026 08:23:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WczZw5wu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 191001F00897;
	Mon, 30 Nov 2026 08:23:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796027007;
	bh=cRlsaj9/Ctli6YdKJaTXpLculzYjJGfDUh0pY3EG2RE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=WczZw5wujuMif2F6Xgjo0wjsQXk0sECGpE5BQT93qM7F7puZqF3KhQeuBPDeD4hWC
	 3TbpeJK0Ydseekj+oacEN60csYi+41qLPEI0XOqcQ3cDfNABQKuPA201FZ1+A0TMHr
	 zYfIU1CKnqHEWkYKEJ3jTkRfIBw24qbtJOZtfM+hTSsWG3hAJmbSjW4/R2IhO6ds70
	 4H8JtkDiCgEscDWnhs4N9YzAsxbBE/BLSJ3c9GutwCjbDFSBDCkb1V0EOgficBRP0i
	 SMlfvbsGlalenxAO9WJ4Hnqh00vFkRP28EJS/3XAbKJWRuldmM+WuAGSYzxp2wrHK1
	 asJLgJKtHJmtw==
Message-ID: <d0cd687f-43f4-4bb0-b8c7-0c81f3fcd3b3@kernel.org>
Date: Mon, 30 Nov 2026 09:23:25 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH v2 0/2] iio: gyro: header cleanups
To: Jonathan Cameron <jic23@kernel.org>
Cc: =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Michael Hennerich <Michael.Hennerich@analog.com>,
 David Lechner <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>,
 Nishant Malpani <nish.malpani25@gmail.com>, linux@analog.com,
 linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261129-gyro-kernel-header-removal-v2-0-f5e25f2b64c4@kernel.org>
 <20261130002554.43317792@jic23-hlaptop>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261130002554.43317792@jic23-hlaptop>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 30-Nov-26 1:25, Jonathan Cameron wrote:
> On Sun, 29 Nov 2026 20:33:35 +0100
> Joshua Crofts <crofts@kernel.org> wrote:
> 
>> Remove any kernel.h occurences in gyro/ and update the headers in
>> accordance with IWYU (at least loosely).
>> 
>> Signed-off-by: Joshua Crofts <crofts@kernel.org>
> Sashiko failed to apply. I can't be bothered to figure out why.
> This addressed the appropriate bits of what it called out on v1
> so applied to the testing branch of iio.git.
Bad rebase unfortunately. Luckily nobody touched the drivers in the
meantime.

Thanks.

-- 
Kind regards,
Joshua Crofts
