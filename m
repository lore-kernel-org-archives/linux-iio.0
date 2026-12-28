Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798481801;
	b=rT9ndojaGzqO3qJuDmv56vv1dPFi22Qa76GjMvLWpSs8A57opmed1LY4n7sY/jklNXnm
	 Nthu1cOkpKsV3aWvm4Us4XWGbsLIn3P2lB01IBGkZkEU5XStQdr8o9eVeDTXRZRBbUdj8
	 sSMGRuehNgfLeBcKslE7VacbIPTyJU7GgL7oeCNWMHcn83MYf7n30wtgW3wIsWSISuTd/
	 8Zuvm+wedvJNq7R+VMLkD4BXJZwgpnd8IBhmvDKTBFgR8dqmuXK+5s7EHNQp/qesFGiTH
	 7z4ikn+GhlF9OD32okkKZnB7f4Zu25X3tIsgMB2q9YNQSEfHYP7qJdD+BD0AAS7405A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798481801;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=IhYfkXEhOZrqspJqK3YPG+aFH/aoZyyhNSj4cIiSHR4=;
	b=pVIiNNSVIw2nC4FRB1O+UcJP5BD61TF3lb3fGwl/E0qwjlLplOTOPDQpGnWoqq136P2M
	 1Lt+VgKb+5X1vLVoz3qcc7542yhxWa8nj54uJzi+bes7lZbo9mime0iKOpJ1Bi9tIAwKi
	 CAc1LpTpucJ7P9JBIb47RPnAaJpCUwqXNjuLuOrj6y1vdOzhuBQHMyLZDgYJmd87HJgHh
	 2rFnh9YLHFQSNKiJNqXij5LkGmAqW62ZXDOKiX83CN2axU6hXXdqTr9WBtBjubYkYdIzW
	 KUuQsKpj6tOXcVKy04MB2MZisu+4A2uh0c3lWeWC1w+KP0C2fzr/1EN5Js1/fsLnFVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n2nrdcyz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8595C606A31F
	for <linux-iio@vger.kernel.org>; Mon, 28 Dec 2026 18:16:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n2nrdcyz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4748F1F000D9;
	Mon, 28 Dec 2026 18:16:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798481801;
	bh=IhYfkXEhOZrqspJqK3YPG+aFH/aoZyyhNSj4cIiSHR4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=n2nrdcyz3sZpJHb+bdRJuQH3cA5piRBBmqyxp/yAFQLWywL7UWsMXIfRp3hP8tZaQ
	 dvHUxLglXpC9igqU/aQMyN2fDQAkflTfHWDjTYtapNbTAwLm7iV5z+m+JlwMNhs6jo
	 YZe3y6l7QbV9ikjMcASG508WwnFqZKdbV3sLz9kbQ9pGASJjrAnUuqyJy4Ewn4a4Cd
	 hLVHCRhPxUpzUBiopncwwfyS49Z7ZJI7RwMN0QyST7z22fzkd78N/tWu8eDvXkPBNe
	 lDh6V9WJNPqtaYQKRoKdlQ0qWv0lbIhBTe07Ae57brey3vmNjmfdmzWXq6uOj7MsTG
	 vitFO/STD/X+g==
Date: Mon, 28 Dec 2026 18:16:33 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Vaibhav Chahar <vaibhav.chahar26@gmail.com>
Cc: Marius Cristea <marius.cristea@microchip.com>, David Lechner
 <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org
Subject: Re: [PATCH v3] iio: adc: mcp3564: Fix command byte corruption in
 mcp3564_write_24bits()
Message-ID: <20261228181633.16059ab3@jic23-hlaptop>
In-Reply-To: <20261222-mcp3564-fixes-v3-1-01f1be231692@gmail.com>
References: <20261222-mcp3564-fixes-v3-1-01f1be231692@gmail.com>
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

On Tue, 22 Dec 2026 16:35:47 +0530
Vaibhav Chahar <vaibhav.chahar26@gmail.com> wrote:

> In mcp3564_write_24bits(), the 8 bit SPI command byte is placed into
> bits [31:24] of val.
> 
> As negative calibration bias in IIO_CHAN_INFO_CALIBBIAS valid range
> is -8388608 to 8388607 the signed int value is converted to u32 with
> bits [31:24] sign extended to 0xff. Because of this extension in val,
> ORing the command byte into bits [31:24] leaves them set to 0xff,
> corrupting the command byte.
> 
> mcp3564_cmd_write() returns u8, which is converted to signed int before
> << by 24. Due to this, if dev_addr (CMD[7:6]) is 2 or 3, bit 7 gets
> shifted into bit 31, which is the sign bit causing undefined behaviour.
> 
> Instead of shifting command byte left by 24, ORing with val and
> converting it with cpu_to_be32(), use u8 buf[4] and store return value
> of mcp3564_cmd_write() into buf[0], dropping << 24 shift and fixing
> undefined behaviour. As the 24 bit data is MSb-first,
> put_unaligned_be24(val, &buf[1]) writes the lower 24 bits in
> big-endian order into buf[1..3], ignoring bits [31:24]. This
> matches the actual 1 byte command + 3 byte big endian payload layout
> on the wire.
> 
> Fixes: 33ec3e5fc1ea ("iio: adc: adding support for MCP3564 ADC")
> Signed-off-by: Vaibhav Chahar <vaibhav.chahar26@gmail.com>
Looks good to me. Applied to the fixes-togreg-for-7.5 branch of iio.git.
In common with everything else I'm queuing up at the moment given I will
be rebasing that tree on rc1 once available, there is still time for
any additional feedback.

Thanks,

Jonathan
