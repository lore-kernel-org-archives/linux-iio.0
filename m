Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795998432;
	b=Ipwn9u3wmeYM3QWQi+j/xO9YHto+qC6oUTqPNV/uvbVxOIfQbrO2gvW5JQzH7ktK4thF
	 DAqKvf4V/Am3YATCQMsuJM6OHggdQEJpVHox2MfILP/9Uo36w6oAKWgM1yGfW8aTwsu24
	 m1AGfWF0pVd5rOEXIR7KbxOl0RgB4WNrX/wFNa6nDhA3W8kcy4aTSbbe7nSYTZ8w9L4/Q
	 VuWw1ntMaRxA9dYS02CkVf3JdkKh7OHXfTyvfZ2BzwrCDqu9JnpooN8gA+4kDkWwuKNjz
	 XNM3heiwBUpRNQDjxTowWyFKKRWsum/bwvuIulmlaPg6m9uHiF6EyFi2ZDsw5tc+t2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795998432;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=498CFJMtHGskmxCSMcO1L/h/zlm5V8XHwY/apKqM7zk=;
	b=Yxt4akMGsbMAtg/vT8iAVyKy9UykxR7aBCM5aMIIbo4rbuvs8e5xIZlpO9I4esUvwaES
	 nQNoiH6aW1whIvFKsp4FF5MoE116NePiKGLyAlxdY/4cR41qAS8L3Z85irJ53kapznPo2
	 XsyklYnewY6okbrStpu471Xgxe5HpWJbvSKGSm0M2pmpMzjY4ypxnYieQjCydDptWb6zp
	 1i+zqB6SKdtJQLWjrW69qdlSG9lKqDpaRjZplwhocyKzBpdMXuZY3lUb6CusNF1GNFdLB
	 awlKFdyxvyMyiUH3H2FCJ+vL1NssGbKlrjepENbJWXLVMp7o4GAzTV6MqH4SBSQKT6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jrb4rMCX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63DF1606A31C
	for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 00:27:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jrb4rMCX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C6571F000C1;
	Mon, 30 Nov 2026 00:27:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795998432;
	bh=498CFJMtHGskmxCSMcO1L/h/zlm5V8XHwY/apKqM7zk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Jrb4rMCXizb634qK0h2EPWkZUVs/8kUhOMjCReIyaaUldJ2vzN9t87IRqJVQd38Mi
	 2ebX5SofqRglbKcbJV0IcsYkICyOpwaYIiftRrNJ3Om37W4ct96bLGzGCzjus7racx
	 GnhtmtUIHjmhtgZhlehutGwKGl7rCjs2ehK/EpGRu3k8JBeuqQ/mi680hQR95tnBV9
	 6asauRXB5VjnbF+8JqRYKy4suDCxIriauZczfp5BvaMkDpCvVX6v6pliAa6k4K2SWw
	 GReP9dYgkMuBHeZXMmGdtvnpeKHEgRbCPkrtn30zRVZD4BZf3+FYGfT/RmpOc5ztsM
	 jwkuAMPv/zSSw==
Date: Mon, 30 Nov 2026 00:27:06 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Zhiqi Zhang <zhiqizhangg@gmail.com>
Cc: Tomasz Duszynski <tduszyns@gmail.com>, David Lechner
 <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, Arnav Kapoor <kapoorarnav43@gmail.com>,
 linux-iio@vger.kernel.org
Subject: Re: [PATCH v3] iio: chemical: pms7003: Reject frames with invalid
 length
Message-ID: <20261130002706.5f800271@jic23-hlaptop>
In-Reply-To: <20261128051050.20829-1-zhiqizhangg@gmail.com>
References: <20261128051050.20829-1-zhiqizhangg@gmail.com>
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

On Sat, 28 Nov 2026 13:10:50 +0800
Zhiqi Zhang <zhiqizhangg@gmail.com> wrote:

> The PMS7003 driver accepts any frame data length up to the size of its
> frame buffer. This lets a device send a frame with a length shorter than
> the two checksum bytes. When that frame is completed,
> pms7003_frame_is_okay() subtracts PMS7003_CHECKSUM_LENGTH and reads the
> checksum from before frame->data.
> 
> Reject data lengths shorter than the checksum before storing the expected
> frame length. Keep other lengths up to the frame buffer size accepted so
> short command replies and compatible Plantower measurement frames can
> still complete.
> 
> Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
> Reviewed-by: Arnav Kapoor <kapoorarnav43@gmail.com>
Applied to the testing branch of iio.git. As such this is lined up
for the coming merge window.

Thanks

Jonathan
