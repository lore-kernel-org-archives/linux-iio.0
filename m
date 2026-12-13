Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797188756;
	b=HtuO9EicrjiuNXZ6iKPFfzhYN8c5V32zz4nEd1MEmK5j12ndjtG9NNSyhPWMi+KqILxk
	 6Y/JLIaN0Eb7v05qqsAzRUIfw5weGPpoK7UQhiWCDCptA7RCWJ2T2oHYa1b7+NXn1u3h4
	 pAqTHU/CaeYc/pI9LRlKuYa6fggzOl3b+re/i0RrhjTs3bz5OnPgMMkq2ivq9ArTq3KQ2
	 zzovUXCGFTNCatuH+kHUyFkRle3gvwDem/2AEtYkDIBDWbA9dl3uq3fWRjTetJaGUyzhu
	 5qBCrcC7aHlNKHcLQkPatoP6uuqj5PIst3DQvQUuIr2r1mLCRGUrnWbJlqZi/uv+YsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797188756;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=QNkprMep6xHc1fg5NV7LSS05n9R7O2Ae5bFfZOM/Zxg=;
	b=wTZRO2bjOvo7eanfOcLz7Hs3Vu2lZmw76ZcZ1FheI0DF7/23mOiTHu5ZIUzf9mRU8pvS
	 +s6sUp31EBBo6q8TNNIMprX2geX9ncH/tWShqbjYEDdYd5UgekTEi66CCOeNTn1Jp2GyR
	 ycf0bCaLRbE9H2KiKgE57aQq5fyAoF0PkeuLqcLv6Kf8G7+XFMNnZUPK5NJFMebboRn6E
	 DZ/fg+7g/uxWJoiKtaGVsPLRtxCmVTOPVCQxk2eJjyv2b1gdjL2z9qF+idtX0SJYjNG0C
	 FYgKGCInfrPqqlYTWKhIFQx+UsxPhmvZRcdWv+t2y2tVZAi/jzBhGuSNJTEbg8ChPTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W10LdMWC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0BF1606A31D;
	Sun, 13 Dec 2026 19:05:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W10LdMWC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 626F71F00936;
	Sun, 13 Dec 2026 19:05:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797188756;
	bh=QNkprMep6xHc1fg5NV7LSS05n9R7O2Ae5bFfZOM/Zxg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=W10LdMWC8l1wbbQ1cLMR6vCQ9tKfeVmmL5PvkuHQBc4orGGh+X7RI6zXOzGm24gao
	 P+DOvoiZ/f+B95MiEJWl1byH5Oe22WncktvYsz+Gnr83hca5xn+P3eqBaj0hQN67bR
	 t/1pS8Rtm2/eGLu25JPz7TuKT3PfIxOJp3+HNtFUvOcdCObKE0Qc+A+1aGkGkC2gFw
	 SDKG4WJsE0YIhXactm1cNvVo6kLAlqgL91huae2kPBHm94hO0VEBPqzgeI7g1evDbz
	 ioZC9CtA3UR+8Yr4pB4NjH44CspsIzkfYWnT0UaPX7B2j+756axBsJQnxvD/1rJ0k9
	 f+EhOOPEyFwjQ==
Date: Sun, 13 Dec 2026 19:05:51 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Janani Sunil <janani.sunil@analog.com>
Cc: Marcelo Schmitt <marcelo.schmitt@analog.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Michael Hennerich <Michael.Hennerich@analog.com>,
 David Lechner <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Ana-Maria Cusco
 <ana-maria.cusco@analog.com>, Conor Dooley <conor.dooley@microchip.com>,
 <linux-iio@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux@analog.com>, <devicetree@vger.kernel.org>, Janani Sunil
 <jananisunil.dev@gmail.com>
Subject: Re: [PATCH v2 00/18] iio: adc: ad4170-4: Fixes and
 AD4171-8/AD4190-8/AD4195-8 support
Message-ID: <20261213190551.57d5aa87@jic23-hlaptop>
In-Reply-To: <20261210-ad419x-release-v2-0-f51041539ebe@analog.com>
References: <20261210-ad419x-release-v2-0-f51041539ebe@analog.com>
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

On Thu, 10 Dec 2026 16:52:12 +0100
Janani Sunil <janani.sunil@analog.com> wrote:

> This series fixes several issues in the existing AD4170-4 driver and
> binding. The series also adds support for the eight differential input
> AD4171-8, AD4190-8 and AD4195-8.
Check the bug sashiko is reporting.
https://sashiko.dev/#/patchset/20261210-ad419x-release-v2-0-f51041539ebe%40analog.com

If it is wrong, then just reply to say that here.

Note you can do this ahead of me asking by taking a look
to see what is there.  Saves everyone a little time!

J
