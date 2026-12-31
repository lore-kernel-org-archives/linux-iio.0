Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798737271;
	b=zDBd1eSxVFCoJkkLQq9Y6IdC6+QaFCPbWWt2TaEMwdsGIZ5qdwCwj82A04KNvDoxb+nc
	 uUPd+c3D3ubNcJ6hZi9I2aSivY5xhdC1gLTU9Uahw6OwBSxqydGDdGGMlgoLt0glzsiPQ
	 UtZysNuwgmWfqA1DRdu/1ZrVjAFPrOZ7ul7iYh4rXFuZGChSFuRalrgVebQgD7/vbZMDT
	 kaxotLHaOkKKLnN+MyFvCfqNIkQ0dFy8jNK2u5v8Y2IY4HzNKlhjZaetH1GJqa3Eaxli8
	 r1cNnos72lN898RiNMj1SD8qHRPn0v9JUwa+ofmvaBZTy5FxHoqpHPj2n8KhOtrKAwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798737271;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=0Tnf4+wwOkypFavBb6vkSGQUu4Wpr/QsS2tGxhXqnME=;
	b=IFAk6z2iN/qML78XKea3fs87ThRDB0nv9/p8ebwobxqD6+6xn6OxqQmJsjkopsjFlMmk
	 CWGDvSUSQb772KyYfPGqchuKdxICrxMzM7gwSJ70ItRWatZx7uCqJbzQaDjkpj0DLC2R9
	 CNJLwDlRhALDVOVsa8PN+FsWpuWSfUZGpNcYTDT12POoX8k4upztAzCti9GHsfIG1ISpM
	 yfSkzCoPe2dn5VEQF6bh4sHku8yssSqH+1pACjRx+lQlNVHQM7soz/e4gzzzN/qHJ6Puq
	 yucaUmBlAMgbCKCGUNTOStnwbXkU2c+Ku1vr2+4J/I6yWRa+SpUPPZs3mIYcjQR91Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pm2Zgjq+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58619606A31F;
	Thu, 31 Dec 2026 17:14:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pm2Zgjq+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 699D41F000CA;
	Thu, 31 Dec 2026 17:14:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798737271;
	bh=0Tnf4+wwOkypFavBb6vkSGQUu4Wpr/QsS2tGxhXqnME=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Pm2Zgjq+PjyNfWns5M1RPixvWB0Mado/3t3RdRTCT9Ww9bEij9zT1Ne86upB3ssUA
	 nV52CkmqvvfsWSMqh1487Xy8Q+Cd6LdQuulOiSzDMrTeLA4X0OOeisbBdvrl3FKZHF
	 yAPdWRVJsRI71kpgBurau5GSyBziyqZJvXoEK8UyU1WeCaTqOIyiRRrLBdoJOc/9Ss
	 LpEXpyPGgJE5MCnvQiSMKlXgsJ4J0j/bhcwjVDRvyVdxHO36w2YF6YT02ILcYjCMH/
	 hxIxwBeOLP3HvpF0VM2C7L1UOUmnUxo208EsB9WHNLgy11X2ATHMRAJOe++9bhKhLx
	 PBGJNu1NjZe8A==
Date: Thu, 31 Dec 2026 17:14:22 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Jun Yan <jerrysteve1101@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 10/12] iio: gyro: bmg160: move trigger setup into a
 helper
Message-ID: <20261231171422.5bf28e8a@jic23-hlaptop>
In-Reply-To: <20261230082334.1664618-11-jerrysteve1101@gmail.com>
References: <20261230082334.1664618-1-jerrysteve1101@gmail.com>
	<20261230082334.1664618-11-jerrysteve1101@gmail.com>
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

On Wed, 30 Dec 2026 16:23:31 +0800
Jun Yan <jerrysteve1101@gmail.com> wrote:

> The trigger allocation and registration are currently inlined in
> bmg160_core_probe(), while the interrupt setup code is about to grow
> with trigger type parsing, interrupt pin selection and output mode
> configuration.  Move the trigger setup into a dedicated helper to keep
> bmg160_core_probe() focused on device initialization.
> 
> Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>

You have two very similar sets of changes. I'd have proposed
only one until review feedback had come in.  Take everything
that has been said about the bmi088 and see what applies in here before
sending a v2.  I'm not going to spend time reviewing before that.

Thanks,

Jonathan

