Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798641556;
	b=xgWUZ1r77c/JCFzX3pJ3pBJ4mcFpXTr2EEfPfqLYtzfFQ8/9QINZT+hS6yiqHLl1m4XH
	 na82c0/OK5LdT4pJyHvX1D1XFpbiIKvBuJDUXfNKl1DXxRMUFCY9P3Ry/bPMz7OZ/xfCF
	 OHgV94J0tMtUUqGdSpLQlXc6v+7j6LiEyR3zgTFpnjLouRTq68L83FA+KhY+vj7ZhhDMt
	 0O27YQrGs5g9UbrfO70R64fQCpwxqiug7h1ggj6BLx2G9+acPUmTqSTBoRSBIRl8y9snl
	 xgGbkxgXDSSoQvi6fuLqtyCCnlEJGa5r+gOHC8ZxpWol/4SoFWhA811vUbB9Ecwp9Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798641556;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=JbKR9MArLQNTgCTUWW9SOSNxrJFSUGFdlecf7FusPWc=;
	b=pdlfueht6z9boXAqYh3fO+vzgqtCR7sSjIhT/ybFbRfosmZiL0JqhsuvSq6zorop3M4u
	 1y/ozleot1rgJ9KXhO1vGwNHRvt1dqQ7ubxUW0T/agSxF4YCAhPY92tF0V2blZFV41YkF
	 TcYcazpXNB725Xeb3ETigVs7r2Yl4PQZnwm3Lz3AG/g1Lm95nGGEkCAiIbE6ZFJgLAi06
	 pb8/AEURbwTEc4QVBlcuVZsiqNY8xdt/tVHdu5xPxGNxd8vgNyPzG5Chcx52+tABoIzuh
	 GjEu1bFGigmzzwzvP+X+IoxYcSlYHeBygq5S7mnKqL6JYsNVHeCn2kDvB1U6TgkzRHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ompq44GB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8DBF606A31F;
	Wed, 30 Dec 2026 14:39:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ompq44GB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E839A1F000D9;
	Wed, 30 Dec 2026 14:39:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798641556;
	bh=JbKR9MArLQNTgCTUWW9SOSNxrJFSUGFdlecf7FusPWc=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=ompq44GBhpB7XhztZamC9BmqshYsqhf1nxHR3TvFleG5fd1MF9e/gzjcQIowsUlwt
	 S7QQa64TM/QSnxddwHmQI5j7a55w81SCdb4Gk0d4nGhgJCBG5fo3KFGHMQBctMKDcr
	 7+pCaO/BS4x0Nyj/+igOxh0EaAAR5ecMvGI7mK5Wrft3IV4Te2l9ewwsxM434tpXXL
	 B043uB3QyXqeSU2NN/a/A/hbEYASiu/ZlKO0tMM9D5dhV2e65uiwyWUNHr16kRiD6C
	 u6BXR1Gl6FgMvT4OlVhKBUneXmPYucaAu31Xa7VCAnaOv1N7/Lp9A/pKNEEHEVRyWr
	 JkvcZVROps79w==
Date: Wed, 30 Dec 2026 14:39:07 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Joshua Crofts <crofts@kernel.org>
Cc: Matti Vaittinen <mazziesaccount@gmail.com>, Matti Vaittinen
 <matti.vaittinen@fi.rohmeurope.com>, Matti Vaittinen
 <matti.vaittinen@linux.dev>, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] documentation: iio: Add temperature scale
Message-ID: <20261230143907.19757f3f@jic23-hlaptop>
In-Reply-To: <3ae6b477-44bd-48a2-a7e8-50351eed30dd@kernel.org>
References: <ec8e39723be806468f66b0b9c5ce2adb97d90715.1797318584.git.mazziesaccount@gmail.com>
	<3ae6b477-44bd-48a2-a7e8-50351eed30dd@kernel.org>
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

On Thu, 17 Dec 2026 12:35:26 +0100
Joshua Crofts <crofts@kernel.org> wrote:

> On 15-Dec-26 8:11, Matti Vaittinen wrote:
> > From: Matti Vaittinen <mazziesaccount@gmail.com>
> > 
> > While drafting some IIO guide, I noticed the scaling file for raw
> > temperature values is not listed. This was a bit confusing and for a
> > second I was thinking that I may have misunderstood something. It is
> > reasonable to assume, that while I am unique, there may be others who
> > are somewhat similar, and can thus end up having that second of
> > confusion as well.
> > 
> > Prevent accumulating more confusing seconds and add the missing
> > temperature scale file to the list of documented files.
> > 
> > Ps.
> > I still have a nagging feeling that maybe there is a reason for omitting
> > this file, and maybe I missed something. So second of confusion has
> > already become a good minute of feeling unsure!  
> 
> This should probably go under the ---.
> 
> Reviewed-by: Joshua Crofts <crofts@kernel.org>
> 

Applied with a rewritten commit message to just say it's used a lot
and is missing.  There are probably quite a few of these :(

Thanks,

Jonathan
