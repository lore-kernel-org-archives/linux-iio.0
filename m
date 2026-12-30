Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798639101;
	b=NJ10ppuvZr8j1i5+vvD06xr4mC+vABwyi7Mtu4ruC9UnVxKksrFqwJGBSR7u3xutcF0e
	 ZcqyhXSe9rNKeDmlyuu3Mut8eEPYUNFqO7Z1eOEw2BPtl7bXCjOHXovSPqISbumIRxjwa
	 /0QTrP77m0v6YDGyHUDdTQJ0rCoZXOa64KeNhAjYy2Do/DDbb8s46pYT4ijZHkUXOAdJI
	 YREXNcFn570CxjMYGskVkgOeaxcB2h2J/x/YGy/YoYerQJ30kYXmRl51QjAP+7PyE7XTr
	 TFmbWrxwb9hVG77LDhvlb3fbMkHhErMXuRlEQYgRDtWILo/ZS1w6wd5HZrYy6JEFJrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798639101;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=rB9/kugZuO+1W6ZSc6DVrUGQO48XUVAyxwep7HsIBXE=;
	b=qSegQunle7/Aux7NFeelyyis/zSV/+0YaxnWjgReRLDI4g5v+nrQUt416gU8OGk6mu1+
	 CUfyvdrtkAvdLJRvs17UR04bLnjT8JzFyDAKhk0G6n6PdCESwfuJtN3xUFt6ZoxSd7/qA
	 zJLuZA8rDXv1dDYoksPbZd8gILWnbnmdC7YXUMvePh0VVhs1JoiqtdP2201xolTVLP6+g
	 DjUrE26pdKPHvL95SvuRLkDrw/b3bC6axnOJaI1TClXh0nJ5I7MgNnuJ3ZBCGw9ESa+dy
	 /S8dNkQhxy43FultEO9ASkmcp1s/R2nXwUE+r7bddZx2ySiBHyyeQSmhGqGBqo7FNNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eID2FFq9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A54DB606A688
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 13:58:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eID2FFq9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8130F1F000DA;
	Wed, 30 Dec 2026 13:58:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798639101;
	bh=rB9/kugZuO+1W6ZSc6DVrUGQO48XUVAyxwep7HsIBXE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=eID2FFq9iFgjFG+NM88NVwcAnQ/g0LAqsf7YgdcjzPpg+Tvu3w1UilvquEpgTeZ0C
	 m7Glyrfw4QtDtqmJCfmJjErUzvmADN9IeiC5ZUlusjaN7Gy8fRE/7igQWw8Tmk7BOq
	 VHcRwkqB/+lE9Iqghsagrvd5L2GuXESASuBbMkVp18Z+2RqzSY6B9MEiHtJGeMTs8d
	 fz87Zf08AdwQkXvdgJ/FGivkfc3Zl2TYW3O8mUjLSAoV7griY3Ond0rYcJoACtRx4f
	 3QIS3U46HcMK3n6vvr+sn+OCexlINNjN4R9sFvXuWTlvsvh/XDtbepfrP7qAgdBqr0
	 mM+Er2FfA2kPQ==
Date: Wed, 30 Dec 2026 13:58:10 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Cc: maoyixie.tju@gmail.com, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, Denis Rastyogin <gerben@altlinux.org>,
 Nishant Malpani <nish.malpani25@gmail.com>, David Lechner
 <dlechner@baylibre.com>, Michael Hennerich <Michael.Hennerich@analog.com>,
 Crt Mori <cmo@melexis.com>, Antoniu Miclaus <antoniu.miclaus@analog.com>,
 Jagath Jog J <jagathjog1996@gmail.com>, Marcelo Schmitt
 <marcelo.schmitt@analog.com>, Marek Vasut <marek.vasut@mailbox.org>,
 Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>, linux@analog.com,
 linux-iio@vger.kernel.org
Subject: Re: [PATCH 5/8] iio: imu: inv_icm42600: clamp the FIFO count to the
 buffer size
Message-ID: <20261230135810.7426e139@jic23-hlaptop>
In-Reply-To: <20261214-iio-register-value-checks-v1-5-2b1df35ea10b@gmail.com>
References: <20261214-iio-register-value-checks-v1-0-2b1df35ea10b@gmail.com>
	<20261214-iio-register-value-checks-v1-5-2b1df35ea10b@gmail.com>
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

On Mon, 14 Dec 2026 14:44:05 +0800
Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org> wrote:

> From: Maoyi Xie <maoyixie.tju@gmail.com>
> 
> On the hwfifo flush path, inv_icm42600_buffer_fifo_read() limits the
> FIFO_COUNT read from the chip only to max * 16 bytes. max follows the
> size of a read() on the buffer. With max above 130, a count above the
> 2080 bytes of st->fifo.data makes regmap_noinc_read() write past it.
> This needs a chip or bus that returns a count it should not.
> 
> Clamp max_count to the size of st->fifo.data, as was done for
> inv_icm45600 in commit 97e20f3d8630 ("iio: imu: inv_icm45600: clamp the
> device-reported FIFO sample count").
> 
> Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
Seems fine to me, but I'd like Jean-Baptiste to take a look if possible.

Thanks,

Jonathan

> ---
> Found with a CodeQL-based static analysis tool that we are developing.
> Reproduced in a userspace harness under ASan. Not tested on hardware.
> 
> I used an LLM to help write the harness and this patch.
> ---
>  drivers/iio/imu/inv_icm42600/inv_icm42600_buffer.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/iio/imu/inv_icm42600/inv_icm42600_buffer.c b/drivers/iio/imu/inv_icm42600/inv_icm42600_buffer.c
> index 2f72e11a6e31..34ea5c641fea 100644
> --- a/drivers/iio/imu/inv_icm42600/inv_icm42600_buffer.c
> +++ b/drivers/iio/imu/inv_icm42600/inv_icm42600_buffer.c
> @@ -481,7 +481,8 @@ int inv_icm42600_buffer_fifo_read(struct inv_icm42600_state *st,
>  					raw_fifo_count, sizeof(*raw_fifo_count));
>  		if (ret)
>  			return ret;
> -		max_count = max * INV_ICM42600_FIFO_2SENSORS_PACKET_SIZE;
> +		max_count = min(max * INV_ICM42600_FIFO_2SENSORS_PACKET_SIZE,
> +				sizeof(st->fifo.data));
>  		st->fifo.count = min(be16_to_cpup(raw_fifo_count), max_count);
>  		if (st->fifo.count == 0)
>  			return 0;
> 

