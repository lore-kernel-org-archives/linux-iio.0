Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796425577;
	b=mJztVlLQuMeCiSlRqV16Y/cEXeAPRutg30OQWTh+zqDpU4d2SAJ6f9MWiJmlvMyHsF3n
	 Gvo2mvRjzjXQbtfNRXbsseq/xFG7rRIWf5ldgraD46GzJCd+wsz/di7edJ7PfTERDn4ql
	 GZt7f4Ecad4l2Gpb/G0GKirc2nLzk7EpULzjgPiWDAEAh+Q5UC6UorBkqkqO8Bfj5e2CR
	 oyeim80LWbBCUwVs4sQxPYvWLethHwiT1HJ2k8cSFE9/3MWJ9VOiH5KnvoCO/JLYILPhm
	 AVLdYMd9jEJxMrZN+9bHtCnVEu7VFKJJy3gsykGiYMUK8R4VVNtKmiceqIff5M6g5tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796425577;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=tOsJLOKtXWr1H4ILDmyRKuzdg0crkV4kmh6hwwz1YzQ=;
	b=DCRJTCt/bUgjTWw3bErubAGZcHT12/EINrf0MfFG9iQzP9PZzQsSOcgLvjTMQ3kgaGKe
	 VN+ShO42TFCxexWZpC+9QgA3Pidq7mz+vg1rRQUQbHRqYrq3r37V8LTi/X1FQkrU72YQi
	 CmNfTFrttl/aBvx3j8lI9M8/DylU/WeGss79QNTXBrxW2Jzn5+QIG2PsRKTD3UO/nQE4J
	 PX4Gdb9T8naDgKE96O9YBiHSrGi7QXbB9J1xxVPOdbNw+Fz7e+gi032aPcQDv/Oa434dw
	 ZDF2+6ntmsRh6JfW4s2ASlEwYklb9UP3ZQ9/IzDFiO1mx0kFdJDKOaXDFxfml9m+ShQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KqUGh7fS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8082F606A322;
	Fri,  4 Dec 2026 23:06:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KqUGh7fS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 697431F0093B;
	Fri,  4 Dec 2026 23:06:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796425577;
	bh=tOsJLOKtXWr1H4ILDmyRKuzdg0crkV4kmh6hwwz1YzQ=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=KqUGh7fSSF+lo/zZLoaHXQZ9JSfCgUbtNY907Iie1zJphyy4FLMagnJ4tVYiQfKVp
	 8pPT3/AooW6XooOngfnj8sRRC9fzAJJr/5Wo2Y3KcEfb2Tcm5R9cqhjeMEdz3JxjOj
	 VQ1mMJy1T8FucmvJicdV616dPctN+8zHAm21yD2OhWJpMcRZpQAjt3m7uoSLAU/BdO
	 yE0OgTtoAAL9EAX8EtdnepagEh5pdHUfzEkZkoUVgC4TEX+JyEDIO+dq7dzXQr1NNg
	 mqS6/8ffXYIqIWU04hOf/hVhzqsQjrwX7CszjDlxnAO193hcbTqziQahJFj7nmtqQ3
	 r8D2Vz1jNA/Vg==
Date: Fri, 4 Dec 2026 23:06:12 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: John Erasmus Mari Geronimo <johnerasmusmari.geronimo@analog.com>
Cc: <linux-iio@vger.kernel.org>, <devicetree@vger.kernel.org>,
 <krzk+dt@kernel.org>, <dlechner@baylibre.com>, <nuno.sa@analog.com>,
 <Michael.Hennerich@analog.com>, <andy@kernel.org>, <robh@kernel.org>,
 <conor+dt@kernel.org>, <joshua.crofts1@gmail.com>
Subject: Re: [PATCH v7 2/2] iio: temperature: add support for Analog Devices
 MAX30210
Message-ID: <20261204230612.3c6314f1@jic23-hlaptop>
In-Reply-To: <20261204040757.1505-1-johnerasmusmari.geronimo@analog.com>
References: <20261129011657.7f1a7f9b@jic23-hlaptop>
	<20261204040757.1505-1-johnerasmusmari.geronimo@analog.com>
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

On Fri, 4 Dec 2026 12:07:57 +0800
John Erasmus Mari Geronimo <johnerasmusmari.geronimo@analog.com> wrote:

> On Sun, 29 Nov 2026 01:16:57 +0000
> Jonathan Cameron <jic23@kernel.org> wrote:
> 
> > Sashiko has a bit of feedback. If it is wrong then just reply here
> > to say why.  I didn't try to figure out if it is or not.
> > https://sashiko.dev/#/patchset/20261125025425.1176-1-johnerasmusmari.geronimo%40analog.com  
> 
> Hi Jonathan,
> 
> Thanks for the review. Sashiko is right, I could reproduce it on the
> hardware: STATUS latches a flag whether or not its source is enabled in
> INT_EN, and a stale A_FULL even survives the FIFO flush.
> 
> It is a bit milder than the report says. Unmasking a source does not
> raise an interrupt by itself, the stale flag is serviced together with
> the next real interrupt. So the worst cases are one spurious threshold
> event right after arming an event, or one FIFO read of a full
> watermark from a nearly empty FIFO, which logs "Invalid data" and skips
> the invalid samples. Nothing is corrupted or lost.
> 
> The fix is ready and tested on the board: read STATUS under the lock
> before a source is enabled, so stale flags are dropped and a pending
> flag of an enabled source is still pushed. It is a small functional
> change, so I would not respin the series only for it. If you are happy
> to apply v7 I will send it as a follow-up patch, and if anything else
> needs a respin it goes into v8.
Ok.  Send that follow up.

Applied this series to the testing branch of iio.git.

Thanks,

Jonathan

> 
> > The only thing I noted isn't a reason for a new spin, so just
> > look at that if the sashiko comments mean we need v8 (or some
> > other feedback comes in).
> >  
> > > +	scoped_guard(mutex, &st->lock)
> > > +		err = max30210_autoconv_put(st);  
> >
> > If you are rolling again for any reason, perhaps just use a guard() here.  
> 
> Will do, together with the above.
> 
> Thanks,
> John Erasmus

