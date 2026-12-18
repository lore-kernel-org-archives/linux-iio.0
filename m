Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797619853;
	b=N5AmjXEo/vEaavVbs4gPW8M7ZlEz/nB8EoENLDVCXi2a7Fn8QcHOngvFNnS0Q5hd4H9X
	 YZKdQxERCnkC7JJMYd768IqqcJ961d2kuPs0GNkf3rT/mDLhwJ8jzJRGMB/g1YbWlC2TG
	 I/u6LrJyd+r6tlqz2q1yYB7M8jwuEKGUs5YwBY99vt789Wv2uWx33VwkQ8RuGJSK9HRZ9
	 VCaEbfP9Hcw709GOk1Z8YwPYyTqFn7FKzEMPpEQG4joeW2SGOg8Bx/M8YV9D6VwTeCd9R
	 8frr618rQL6afvyzhZ5VCY/B/jC7TPKlztpkoWJkj8RNwLPi+fZ7ux0SKf861RvDkhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619853;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=EzHONxWWLRUPYEf274Z5G1bEQy0k/XY2uE200n+nXfM=;
	b=J+DMgh5f+Az1ifhtnGE2e/d/jsm3oIK5e+IOcM78KqS6Z70CuGJ0c4R97u8QU9jjPi/T
	 DYjC3fTZ3mhrf6BpoaA9iCwQ8E57X/dVhkWqmtw26/Hri2itxCpnxYu965HqHl5uKi/1W
	 hDogdJxHRs47bCh92XLyxhzK3x5GNUK3X1u/XpVj5EMSTMjXOqbffSyRxxjo/mLyP5AcF
	 mRInRMztODFkr57LdvLX4HF11MWxxV/E6y2PDVYWd6pQ+KWFnSfIzwWfmUQ7wSmq6nRP1
	 sm7AO2BWGMmyBx+70iUzR7b4HxvTN3jkftS0WPVyW2Sm8rIuSBSP1GhprXAzU7bu6pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dljc73+h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63D30606A336
	for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 18:50:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dljc73+h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C929A1F000DA;
	Fri, 18 Dec 2026 18:50:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797619852;
	bh=EzHONxWWLRUPYEf274Z5G1bEQy0k/XY2uE200n+nXfM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=dljc73+h2l9jPcH3WgsJkwt/TKJX9C132DIYfDoY6ZHN447B7E5ScHWMrPTCE0kTt
	 kxXesEkckYeEpQ9sGZ8zhfnP2/amfkRbRH5TsTwbq+dBhPCLPtTlzLBMHDgBFdctZn
	 94qF2F1p/NZ3hU0+KuABPfQkyQD+C6+GFkDn0xQmDogRh5hYzmMH7lyri8wSNVDsXg
	 bJRHIu9yscxgytKP1cTLJGVe20DaHdfrm2NMq3k7yKzrEy9v8b9nMlPNoh9rWT3Lhb
	 wA8fFNsYhq5E/yhhFQc4N1jAOqs3AJ8BLTTVLA+swKy/xbO7Fatl9s+6ddyQZVaXR7
	 cnahnyVewspJA==
Date: Fri, 18 Dec 2026 18:50:45 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Carson White <carsonwhite060@gmail.com>
Cc: linux-iio@vger.kernel.org, peda@lysator.liu.se, liambeguin@gmail.com,
 and.amer@gmail.com, andy@kernel.org, dlechner@baylibre.com,
 nuno.sa@analog.com
Subject: Re: [DISCUSSION] iio: afe: rescale: Positive val with negative val2
Message-ID: <20261218185045.408269ab@jic23-hlaptop>
In-Reply-To: <CAMrKeeEj5jF7LRTv=pjne-viErJL_P6UPM3avHE1V9bsW1DnVA@mail.gmail.com>
References: <CAMrKeeEj5jF7LRTv=pjne-viErJL_P6UPM3avHE1V9bsW1DnVA@mail.gmail.com>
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

On Sun, 13 Dec 2026 20:46:35 +0900
Carson White <carsonwhite060@gmail.com> wrote:

> Hi all,
> 
> Andy suggested discussing this separately [1]. How should iio-rescale
> handle a source scale with val > 0 and val2 < 0 for
> IIO_VAL_INT_PLUS_MICRO or IIO_VAL_INT_PLUS_NANO?
> 
> Take (1, -500000) in micro units. With unity gain,
> rescale_process_scale() treats it as -1.5, as its comment explains.

I'm struggling to think how we'd ever get that combination. 
Can it come out of some mathemetical quirk?  If not it feels
like that is the result of picking something to do for that case
rather than it being useful.  I'd be fine with just returning an error
instead.

> __iio_format_value() prints -1.500000 for the same pair, and
> iio_multiply_value() also treats it as -1.5.
> 
> rescale_process_offset() adds the signed fraction to the integer
> part, so it divides by +0.5. With a source offset of 1 and a
> rescaler offset of 6, that gives 13. Dividing by -1.5 would give -3.
> The same discrepancy occurs for (1, -500000000) in nano units.
> 
> For val > 0 and val2 < 0, I see three options.
> 
>   - Leave both paths unchanged, keeping the discrepancy.
>   - Use the same sign rule for offsets as for scales. This changes
>     the reported offset from 13 to -3 in the example.
>   - Reject the pair with -EINVAL. My v4 [2] proposed this only for
>     offset reads, so a scale read would still succeed. Rejecting it
>     on both paths would also change existing scale reads.
As per the other branch of this thread. Lets just error out on
values we shouldn't see rather than being careful to handle them
in some consistent (but probably pointless) way.

> 
> Separately, iio_str_to_fixpoint() encodes -1.5 as (-1, 500000) in
> micro units. The offset path divides by -0.5 for that input. We can
> fix that case without changing how we handle (1, -500000).

That one indeed wants fixing. Probably an artefact of no negative
scales.  An alternative might be to just not support negative scales
at all?   Perhaps that is going too far if we have an easy way
to handle them consistently.

> 
> I found this by reading the code and have no hardware report.
> Does any source driver return a positive integer with a negative
> fraction? If so, what does it mean there? For now, should I limit
> the fix to the encoding produced by iio_str_to_fixpoint()?


> 
> Thanks,
> Carson White
> 
> [1] https://lore.kernel.org/r/ax6ArhTYC4Wnl24j@ashevche-desk.local/
> [2] https://lore.kernel.org/r/20261213041557.180-1-carsonwhite060@gmail.com/

