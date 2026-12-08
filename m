Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796817088;
	b=VQk2s9h5llVqK1TtGNEYK5g8WsNJjkELdjto3aZbiGdl2+CrpoMqtrIzNWy5oQtJFvcU
	 0ueWAfQXAnELn+7vHgpx3t1BrJoR0VArNluKxWYZetoDeL1Lozea83DAgTnC0e7M4LnlK
	 KcH5VTpZVYZYgw2qgTU8ZeScUzr4mi06bpvq1RUMiUQVf73qQgrCOyzJbcfCr0MhOPeKV
	 uwe4rN9nEmddWYzdVqxQ+hUQHecrzXIw+PxP22LWs1VQRcmCY1ISXwJk4RwSnGeiDCWxI
	 vC3Z2VbHrLpMkemKYPXzlUwe3rYu8ZpQsl/za10RDDNROeex1A1D5hE6FqxnqIN3hCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817088;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=lwUZJ4WMpa84W8HILPRMhUomhT5wr6vCeDBNUrNrIHc=;
	b=v6C7nbBq7U+JL+jM83uoSG34kXqqrO4j+yYJu31LKznInPubhdGadIn4zyvAqgeCknHU
	 RtlJVuwuFyqacVaxw9yult8OmtcbXrB/zmyAu0uZblVgvsmIF0M/CWRKn5PrDo0A3SDOl
	 bemFTJKBaC6bN4SaocBX3CX9aYY5exGc+L2K8lxgBhFdbkw0Bay06DVKhgxLVCtTo9Yx6
	 a3QYCAI/pngF4NfQiVsLmIeIJMyzncwvdmQF/2pXMS8Smm57ctcBBxOVjzKxPAejmk16B
	 LWx+jysF9O7VgvkWCMx8DCkuY/qMt44q5hj0kxflsefqIH2+xIdUgYovV+Te6wv2sOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jcuy0QrV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8895606A330;
	Wed,  9 Dec 2026 11:51:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jcuy0QrV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE0761F0092B;
	Wed,  9 Dec 2026 11:51:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796817087;
	bh=lwUZJ4WMpa84W8HILPRMhUomhT5wr6vCeDBNUrNrIHc=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Jcuy0QrVwL3jChNqunnPoB1XN+BsY69JOdXzpzWIxb1V6pqd6RV0F811A4dWjHmm1
	 ZZt/ge2yujlGLt2cedO7bhKi2zgaqOHzWMC3JLqXWuRGCI4XA/JBZJwP20I63yP3FU
	 ux4GM67pGrj8N6juYOAEZD5FYpTcR9okkOULFQt1JApY9YhgplCqCbBU7MbvzBT67g
	 CHhEGkVEKJJBE6FKICELfNrul2y8lsLZS2U7I+V1V09VSJS9ayVeLpbgWbqy7M4kUg
	 /TytKYn/CEWHyGHTOy7Zb3KD7GEboFCuP4GKoLO5pL3w2k/kPWAfQVIMrouCI1eHCO
	 QK4PmEjzsqEmg==
From: Mark Brown <broonie@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
 Johan Hovold <johan@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>
Cc: Andy Shevchenko <andriy.shevchenko@intel.com>, 
 Jonathan Cameron <jic23@kernel.org>, linux-iio@vger.kernel.org, 
 linux-kernel@vger.kernel.org, driver-core@lists.linux.dev, 
 linux-sound@vger.kernel.org, Neo Chang <YLCHANG2@nuvoton.com>
In-Reply-To: <20261206-regmap-kunit-val-bits-v4-0-b8b9bac69d9a@gmail.com>
References: <20261206-regmap-kunit-val-bits-v4-0-b8b9bac69d9a@gmail.com>
Subject: Re: [PATCH v4 0/3] regmap: handle values wider than val_bits
 consistently
Message-Id: <179674831526.6344.3931549239968640612.b4-ty@b4>
Date: Tue, 08 Dec 2026 16:45:15 +0000
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1844; i=broonie@kernel.org;
 h=from:subject:message-id; bh=RCcEZt1WIew3o3xG25Je+SxTRH0S2MKlMWqT4nU6EJk=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIlHXZXxnNPbDp8i5dna5/evO2PyhbONvJM/aK+9uEF4
 +23BQ2Pd5SyMIhxMciKKbLEZXG/rC95vYbv4MI2mDmsTCBDGLg4BWAimjsZ/ldxl7RcZdiaufZP
 4yrBNddi4sTcryjknrdUeWo4QfFA/AtGht/com+l3Std2xVvRL2MrfqnPq+tQSe3cMP889UH8/P
 m8wMA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Sun, 06 Dec 2026 12:28:06 +0000, Raffaele Tranfaglia wrote:
> regmap: handle values wider than val_bits consistently
> 
> regmap_write() takes an unsigned int, and what happens to the bits above
> val_bits currently depends on the bus and on the cache type. As agreed
> on the RFC, mask them in the core, before the cache is updated.
> 
> Patch 1 prepares nau8360, which sets val_bits = 16 but writes 32-bit
> values to its DSP registers, so it would break with the masking.
> Patch 2 adds the masking.
> Patch 3 adds the KUnit tests from the RFC, which now pass.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/regmap.git for-7.5

Thanks!

[1/3] ASoC: codecs: nau8360: set val_bits to the widest register size
      https://git.kernel.org/broonie/regmap/c/15008e68e2f6
[2/3] regmap: mask values to val_bits on write
      https://git.kernel.org/broonie/regmap/c/4d4d3b36c5fd
[3/3] regmap: kunit: add tests for values wider than val_bits
      https://git.kernel.org/broonie/regmap/c/a7eaa518c1d8

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent to Linus during
the next merge window (or sooner if it is a bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

Thanks,
Mark

