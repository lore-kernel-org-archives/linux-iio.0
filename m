Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795910753;
	b=3/EOdOaTzTD4GE8kQPTjPOwL45aJdR34wwcN89FlQXD6OajbjA7VhM50Vnf/1PzXn9hL
	 f1Yu5bcgB9klR5SUPHKecMkyfguHN5lO+IdZ918Lg8QWhmVQPQPLgXV9+LNnFtuIZi53j
	 KRUHn9YtwMgDJm/uAWNJJaRpQKftx738vs3VJcSDpHdPHwEbhqWO0mrSMBz6IsrZ7stxx
	 iqCwVF/E7JAgm1M/UlM2XErmtxRV57dj+oBQBrXn08uTRExaHGvBSWvFmRTklWpAYAocg
	 1itMN9o9RA0kw3z2PEYWAsMa2FAN3TAbV+sSqyRs51idmgQBQnrNJ7z4+rvywM/4HqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795910753;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=8oKcbWcjBP6/PEnGaTBqsHTXHPWQQL7Tr9rsGlM+IlU=;
	b=Bivvr/yJVXsI6Q9GarOIbJTntKZdr4jWg2ov+EmPzJpdmWshj9+OOHz8wsmfFbWYswqi
	 OIm4oy1KAg7eBfzS2aSHm4EcQM19EQbALaPcQ4jEf0wiXFKhSs2clnEGLx4ZuYDXycv1t
	 oRKxCYTlGqheYW5lY6DsLAZuti641VcyDepvQjisOG756sWpmGdeyJPsLnQ5o0LcXe90c
	 RAblTRdJ60JBAvt5QYk0NHWYhmZLkYQNjiQPF4zQUUsg9CLfFs3qzno/I7hjlbFqX4vLd
	 Ubx4qakchUJg81Wg/aOQW1J2By40cAUKBATRJvMnQ6gN7NCuyF/PVO6CLwNAJOVLAVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o3cYUAEZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37842606A31C;
	Sun, 29 Nov 2026 00:05:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o3cYUAEZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19DEF1F000C1;
	Sun, 29 Nov 2026 00:05:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795910752;
	bh=8oKcbWcjBP6/PEnGaTBqsHTXHPWQQL7Tr9rsGlM+IlU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=o3cYUAEZwIE3+F9bRVy8oZAC+Wt22JM00H8nFHiGfZ1AixQoAKjxOokLq48pAlaue
	 n0MAwhINZayAlHlgXrJu+mWaZDuPVmNcw7HkRf/TK4zAI8oF77ugObAnXD9/gdJ4AB
	 PWMFHye0PwIrREbIi8rprdyLYLrMFt9AYTaOqBY0WbbzLOeXEhwuOX8uf4RJlHgPWN
	 lGpwOEwYVhVI47FtXLiOycEbbc02b/X0SU4LUKUbysWWS3TVNNsdbYyn/iuJyKPA+9
	 Ik/R2dr0kl5XKhPI/7F6UP5FEJ4nz9byIVxjOnXuhrbIUaIiI6A1lGQW6+OlYgzmMS
	 aonK25UQzf7tQ==
Date: Sun, 29 Nov 2026 00:05:45 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Rodrigo Alencar via B4 Relay
 <devnull+rodrigo.alencar.analog.com@kernel.org>,
 rodrigo.alencar@analog.com, linux-kernel@vger.kernel.org,
 linux-iio@vger.kernel.org, Andrew Morton <akpm@linux-foundation.org>, David
 Lechner <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>
Subject: Re: [PATCH v6 0/7] Add E notation support to kstrtodec64() and IIO
 sysfs writes
Message-ID: <20261129000545.6b6d0a62@jic23-hlaptop>
In-Reply-To: <awQK3pOkzi8fHT3F@ashevche-desk.local>
References: <20261114-e-notation-v6-0-205ca9a1438a@analog.com>
	<20261122204447.56875aea@jic23-hlaptop>
	<awQK3pOkzi8fHT3F@ashevche-desk.local>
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

On Mon, 23 Nov 2026 11:43:58 +0200
Andy Shevchenko <andriy.shevchenko@intel.com> wrote:

> On Sun, Nov 22, 2026 at 08:44:47PM +0000, Jonathan Cameron wrote:
> > On Sat, 14 Nov 2026 14:09:52 +0000
> > Rodrigo Alencar via B4 Relay <devnull+rodrigo.alencar.analog.com@kernel.org> wrote:
> >   
> > > This series lets kstrtoudec64() and kstrtodec64() accept numbers in E
> > > notation (scientific notation), such as "2.7e9", "1.5E-3" or "1e+16".
> > > It then moves the IIO core fixed-point parser over to kstrtodec64(), so
> > > every IIO channel attribute written through iio_write_channel_info()
> > > accepts that format as well.  
> > 
> > Andy, no huge rush on this as we have a few weeks left in the cycle.
> > However I'm relying on you for review of this one.
> > 
> > FWIW looks fine to me and I like all the confidence the tests are bringing!  
> 
> I have nothing to add. Feel free to apply rather sooner, we will see any side
> effects sooner in Linux Next.

Applied.   This week I need to actually remember to circle back and push out
as togreg after the initial 0-day build tests complete :(

Jonathan

> 

