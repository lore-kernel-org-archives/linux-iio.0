Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795907607;
	b=4Qbxwyk1TTKnmR86dTdCvZuR5rYyCkACCX3ooZzN5u15NqwXOXjpCw1oFtAgIwb2poJP
	 EJWhXIZXjRNa8F6ZuTqMcvg3AyzsQv4npgUZOhGCHhRpNcjaYyxxioYWMi2JkZyAB5T9k
	 2M9rd2R2NssNznNNyk2xxHAfn14fHQ3oWdA8KG8rf9OU6CMEb7x9/QDJydlupYK1FlWlt
	 FUNqfFeECAittXzGXL1ZPlsmSAdexhnDMGi9dbsrTAlKPJnm8hhaY+bwFyd089wPeLEBb
	 TDgaXSf4gMKYnKQ5zm+wFui2EnpOuRzJxD7Vj66nfWwL7tDfiBIYgsg0WDO0b0VUgSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795907607;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=BC7ijG9rr4sZyZpk9aWzQkRuBJB1MP24n+bfuWVKAR8=;
	b=cNceys09MpsvSQbpbz5xmyWSaKfmpnXPUUV3h6g524il62xEyhSkcZn4uE9QPUbaaEEw
	 WhqA6KEoHu9zgUyk/G8njU87XIVVyIHr6oFrTnfs+qDhRR5XumvtJq2pCjIKv/j5k7Rhn
	 MPALeKMi+O7FXO2bE1np6JhqXO09q2RSRukFtMmefszvZZf68rpgKddDZSbfR96Wmefg5
	 AY8lz43VxeL89v2GYCKc/uy0US4Gug29m7sQwObagS84q5JAlBlLUO+VwVNw4MG/qoeUc
	 ZIJk4IkOicNM7xT3gf6XMvNy2khYf/BhOgL27+XK7Z9geUPtiUvNY6udACLBN4fT03g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l4IohgV1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56B81606A31C;
	Sat, 28 Nov 2026 23:13:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l4IohgV1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 924011F000C1;
	Sat, 28 Nov 2026 23:13:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795907606;
	bh=BC7ijG9rr4sZyZpk9aWzQkRuBJB1MP24n+bfuWVKAR8=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=l4IohgV1NjL+GWQMlfWwXTHR2vP1u3Oq0vrqLvM2PaFaQQloRY0tPEfo08UqQ3L9x
	 xhYAsJsygwC1OEgzwk2SZEycfEPfsWvCVAQmVlGN3eO+XxDK7emYR55WlEU+MtJqbh
	 Xzphk/2S5/jx1SmBD3T8GcxZ/c1s/+7ezG5KQ8U/F51F7aVjqrPGa3UjvS9NKNM8br
	 Q2bkzBagDj6eVpY8zUGA7fOJQhH97sMRyKQ+kDDfgQwcO7tvWO6GsSJmZPAl8DlGY2
	 qfed6R4uF1pbji5D7tL0PzdAGja/tfZqDB4aGKOlFMGB1pcRTsuK7+IIfCQczAKT6x
	 pOc0f9wTMIjhQ==
Date: Sat, 28 Nov 2026 23:13:21 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: Lucas Stankus <lucas.p.stankus@gmail.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Michael Hennerich <Michael.Hennerich@analog.com>,
 David Lechner <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>,
 Lothar Rubusch <l.rubusch@gmail.com>, linux@analog.com,
 linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH v2 2/7] iio: accel: adxl313: Prevent FIFO buffer
 overflow in adxl313_fifo_transfer()
Message-ID: <20261128231321.16ffd8ae@jic23-hlaptop>
In-Reply-To: <20261123075122.373060-3-lee@kernel.org>
References: <20261123075122.373060-1-lee@kernel.org>
	<20261123075122.373060-3-lee@kernel.org>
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

On Mon, 23 Nov 2026 07:50:28 +0000
Lee Jones <lee@kernel.org> wrote:

> The ADXL313 32-entry FIFO plus one sample held in the output filter can
> yield up to 33 3-axis samples (ADXL313_FIFO_SIZE + 1).  Because of
> missing parentheses in ADXL313_NUM_AXIS * ADXL313_FIFO_SIZE + 1,
> fifo_buf is sized at 97 16-bit elements instead of 99, overflowing the
> buffer by four bytes whenever all 33 entries are read.
> 
> In addition, adxl313_get_samples() returns the 6-bit FIFO_STATUS entries
> field (0..63) without bounds checking, allowing a malfunctioning or
> spoofed bus device to overflow fifo_buf on the heap in
> adxl313_fifo_transfer().
> 
> Parenthesise (ADXL313_FIFO_SIZE + 1) when sizing fifo_buf and reject
> entry counts exceeding ADXL313_FIFO_SIZE + 1 with -EIO in
> adxl313_get_samples().
> 
> Fixes: ff8093fa6ba4 ("iio: accel: adxl313: add buffered FIFO watermark with interrupt handling")
> Closes: https://sashiko.dev/#/bug/linux-6baeb7fe-ad68-4961-b5f9-5f0c7628df1e
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
Applied to the fixes-togreg branch of iio.git.  Depending on when I catch up
with backlog and random other reasons may or may not make it in before end
of the cycle.

Thanks,
Jonathan
