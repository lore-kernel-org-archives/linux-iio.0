Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797127041;
	b=u/efsMSgx2sOj1+GVKkNZmnnRJpPnMuJAU7Xo5oAqAaQfRnVO+1hzQNucnwiENeXDwpm
	 s+98JdXJW0nxuvjujwzgRErqwhHKtBfw5HPM8VC3bQqsud8SKlpthTGEf90emt6SWjdUS
	 8yC8Om8I7E3xtwPouPDPqKsbKKDMXaYh8iqni++hUuEDl9jQwU5DnM31OS5JDsQcTX9TP
	 1mAC894URoS8hi4xICQ+PyBWzuGXMhnI3RwmmOY2J725lTw6E5JKFR+CTJwkRp9ivy33k
	 ZKlFNMHyx9sfmFlAO1lWewBGRSMVCQ0sF+rgjs///rmf4Jtnjw7X59pQD0vMxYf90ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797127041;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=vD3r0/Ev6sQbyg6Wd+wLSiW3YEYwnG4zb80dzvb6x9E=;
	b=jiXLDowvWDMgKZK2zkokyCG1ub6/gvP4iXFfZjMjXB43RvMxXMUbbAl2cd8uM8hFOdoC
	 z2baa6T5O3w8GZwz4UqrUZlphf37lYrhnTcJcvSmi1dPN/jUAw3BBs3C/Xd0ClxJD38Cz
	 zVq23gWkILZPB/qq3vufHHFrBUsDmJ7gS2z2l0D1QfJ46+WjRdqwuywVCaxWfUprmo0nI
	 ry94oC51gfXJyreDrSyC6EOQ1d7MuqRUgTWs4FA/hZyTiUYUpI6wpgFRtQ5Q9qFT7CjTa
	 6T4jUegwOPXTDZGL37RVdZTptJc8r6N5z4seGfaoG8sjzCx6jJdgT/RvyTJGzje4wQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KWxgoxEg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9DF3606A31A;
	Sun, 13 Dec 2026 01:57:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KWxgoxEg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D73FA1F00936;
	Sun, 13 Dec 2026 01:57:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797127041;
	bh=vD3r0/Ev6sQbyg6Wd+wLSiW3YEYwnG4zb80dzvb6x9E=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=KWxgoxEgEJVUCWZGoYZ0BbQLV7RiHR8pSL3rxjvpNMrrgs+S6ckJa0P9p5T8WseQr
	 rZ2MVfR91jJVgz9v+3AJoUdU9LOQw6yIsh7CcaKx2w2adN5WzwcslNLIvpio1OSYyV
	 9zNsPxCDrunjQJ3AC0g7Skv79TnD3CyIsBOnQoDFp+LJtbv218G9GjNgZIwYbcXfXZ
	 a1Opjnf6HjDnrT4rbuJiJ7kM2nPw78Kj6eKexYdl4liSS99aEVy73kelIPkjUUA2rw
	 pzz03/F5+qMmRYcu+0oUZjUTNjtg0+EP2VHMkKiNIF0mqnYitfPE4hFdRUbdPw6JDJ
	 Y5lEi6DG94XPg==
Date: Sun, 13 Dec 2026 01:57:14 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: John Erasmus Mari Geronimo <johnerasmusmari.geronimo@analog.com>,
 dlechner@baylibre.com, nuno.sa@analog.com, andy@kernel.org,
 Michael.Hennerich@analog.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, songqiang1304521@gmail.com, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux@analog.com
Subject: Re: [PATCH 2/2] iio: adc: ad5940: add driver for AD5940/AD5941
Message-ID: <20261213015714.54586d9e@jic23-hlaptop>
In-Reply-To: <axwX3qjWeEI97M9F@ashevche-desk.local>
References: <20261211142812.852-1-johnerasmusmari.geronimo@analog.com>
	<20261211142812.852-3-johnerasmusmari.geronimo@analog.com>
	<axwX3qjWeEI97M9F@ashevche-desk.local>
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


Keeping clear of specifics (I haven't even glanced at this patch yet so
I'm very much talking in generalities!)

Quite a bit of the following is about folk who are doing IIO driver development
as part of their day jobs as that can bring extra complexity to the discussion.
I know many IIO developers don't fall in this category so you'll just need to
skip past those bits.

> 
> Jonathan, others, should we in these rather tough times, *require* that there is
> no patches will be accepted (except maybe simplest ones) from anybody who has no
> review track in the subsystem?

Whilst I do feel similarly about mixed quality of postings that we are getting
I'm not (currently) going to start enforcing any strict rules.

That's not to say I don't put repeated posters of less than ideal code (AI or
otherwise) in a slow lane. They are less likely to get their code reviewed if
I'm short on time (which is almost always the case!) and I'm more likely to
bounce it back even when I 'could' tweak things and merge it.  Given I rely
heavily on Andy and few others to keep up with the deluge, annoying any of
us is a bad idea.

Note this sort of email thread tends to get escalated inside companies and can
lead to process changes, improved upstream training etc. I've escalated
such things at my employers, been asked to help solve such situations and to
help with processes to identify problems before they escalate.

Note that whilst there are many teams inside large companies, folk outside
generally aren't going to have the information to take that into account.
So problems from one team can hurt the relationships of those elsewhere.
That doesn't tend to be more than a minor annoyance for those with their
own upstream reputations but it can poison the waters for newer contributors
in the 'good teams'. I've seen this affect well behaved teams I have been
part of :( 

If anyone's management doesn't care at all that their folk are getting this
sort of feedback, then that's a bigger problem!

As to requiring review activity as a gate to merging. There are parts of the
kernel doing this. So far I'd rather not go that way for IIO for a number
of reasons, both of the more philosophical and the practical.

Just for the avoidance of doubt (and it is not really the topic of this thread)
it is absolutely fine if a given developer's only engagement with AI is
responding to valid bug reports from automation. I doubt that will be true for
many doing this as their day jobs, but if you are contributing for fun /
learning, it is your choice how you want to do it!

> 
> TBH I'm fed up with AI from every hole by people who now thinks they enabled in
> a God mode.
> 

AI tooling is incredibly powerful, but it is just that, a tool - not something
that grants super powers! The user is responsible for using it carefully.
I'm not going to call out specific folk but we have both new contributors and
old hands making good use of LLMs.  This is another reason to do more review -
see how it is being used productively.

So a few general comments to folk who are getting feedback similar to this thread.

1) Do more review. That's true for anyone contributing to IIO or anywhere
   else in the kernel. Yes it takes time, but it builds relationships that
   are the key to delivering what your management is screaming about.

   In a trivial example, I'm much more likely to take time in the week before
   a cycle closes to help you get a final driver across the line if you are an
   active and useful member of the upstream community beyond simply throwing
   code over the wall. If anyone gets push back on doing review etc from
   management, then talk to your colleagues. There are often folk in any given
   company who are used to 'explaining upstream' to new teams and particularly
   that reviewing is not a 'nice to have' but rather a fundamental part of
   the process. There are also upstream folk, including me, who will help out
   where we can with educating management.
   We come with (rarely used) big sticks. On the other side of things,
   I occasionally reach out to express appreciation, sometimes for a whole
   team engaging upstream, sometimes for specific individuals.

   For those doing IIO development on their own time, I'd also encourage you
   to spend some of that time reviewing. You'll learn a lot - it is by far
   the best way to learn good kernel coding - that applies to those of us 
   who have been doing this longer than we'd perhaps care to remember.

   To all, show willingness to learn and help others and folk will have
   a lot more sympathy when something goes wrong.  

2) Use AI responsibly. The newer models are excellent. I use them a lot!
   As a public example, Sashiko is an amazing addition to our review process.
   For some things unfiltered 'slop' is fine (throw away tests, experiments
   etc - even posted to the list to support a discussion, just not for merge).
   If people are using AI to write code, I'd expect the bug rate to go way
   down because they can trivially write full test harnesses. I generally
   don't want to ever see that stuff - but I will get grumpy if I know
   someone is using AI for code generation but is letting dumb edge cases
   through. I'm not going to burn my tokens to test your driver, but note
   I do this a lot for specific support the my employer cares about.
   It isn't yet an alternative to the best test engineers, but no one
   lets me have a group of them full time (and they are probably all using
   AI now to speed up their own testing!)

   For kernel code, the standard are higher. Read the output carefully.
   Make sure you understand why every element is there.  Definitely don't
   use LLM generated commit messages without careful editing / rewriting.
   They normally speak to 'what' and miss the much more important 'why'
   which should be bulk of any lengthy commit message.

3) Beware of annoying the reviewers.  They don't have to review your code.
   We want to encourage new contributors so will often spend extra effort
   to effectively hand hold / mentor them through a few series. However,
   it is a lot easier to break down trust than it is to build it. Perhaps
   consider that each bad patch destroys the trust built over at least
   10 good ones.

Anyhow, that's my immediate response, not something I've spent too much time
finessing, so don't read too much into the specific statements.  Hopefully
it does managed to express my personal view point.

Jonathan

