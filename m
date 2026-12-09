Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796797763;
	b=ryL1ATah3kFGjP5wIdX2tzAjxAKT3lKpdt1wFKWeXl7fwYkBBNDAZx6JNul/WK8pd3v3
	 /tE6NYA6O4kbs4ZM/L/z4oeCIajmF/jl1SWqvhEp4RYiGOh8jv/rQYuhhf1xsxOIfF7kM
	 cu2RcFgeICVWGZsd4/ndrroFZgyUmAjskJ6VHbRcts+Ypd3g+YqtsOhLAfEEzBoLfTubv
	 4hT5sDlrVcQEIACzrNpKrtAiTgBNAQErzYG06rBwqD2mZd49y+ik48tdU6NWeqIfwp+Q5
	 Uuz5L54dzAF9lN/doeYL4Mn5MKQuu4kdhaLxj/ZMNqPrdZwyXd4TDQERxmKs5lFTxvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796797763;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:MIME-Version:Content-Type:Content-Disposition;
	bh=g8BC/1pIjT78GL/iAVk+KjP2LdlG5swWvr/VaVAT7AY=;
	b=myN2D4xR2JYqlSeXDWKu/Q4AiHAjpgzWcubhekiTqrMDwvsSfXcaI6wLBX40qdihI+hl
	 iqSaV0TOyco/WMAvuSc0Zki8nCPkUyDjObX/SjZ5leFysGI/DTjDehvPP27gQVMQ1cXCB
	 Xz9T8P29OkNZoATHB94RFhs4V9kyEw50VYaxBogTrbVEe2sEJJ+lWa3JDt/bttBg03hsz
	 SPUt7L6moWVYAhgQ9hMMQ1t3sZVf15W52lxSpBUV66HWUnp9dtvG6aHrQ7+Ia6DAhPW9v
	 Am8lW/Nq4qJe4/jT6WcjETqWrN4NE781/H96SCej1b4tVn/X0C2ZZoVKxPmlq+Ty+Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	arc=none smtp.remote-ip=95.215.58.8
Received: from mta1.migadu.com (out-8.mta1.migadu.com [95.215.58.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84704606A32F
	for <linux-iio@vger.kernel.org>; Wed,  9 Dec 2026 06:29:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84704606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=VKk4SBo7Mhgv5g//SZKpt6FcBpbKT6XJrJmook00p8A=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796797754; v=1; x=1797402554;
 b=DVAfo+hUMed7Ph4X/uAEvZ5cLhLRhdgMnvLa2F6MbbprzTGcL5pjii1zjy5YXNNsiPMUgLEN
 VcbGuYt8WhOJBmX2+15l2Z8n145RrpuIQF3puon9ejPtoFDo76N2AVGd7xQvWk6jSqDGbA544a9
 3Al71A7xHf+kI+AbT60tSNIY=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id b490c10ddef43029;
	Wed, 09 Dec 2026 06:29:14 +0000
X-Mizu-Trace-ID: b490c10ddef43029
X-Migadu-Flow: FLOW_OUT
Date: Wed, 9 Dec 2026 08:29:07 +0200
From: Matti Vaittinen <matti.vaittinen@linux.dev>
To: Matti Vaittinen <mazziesaccount@gmail.com>,
	Matti Vaittinen <matti.vaittinen@fi.rohmeurope.com>,
	Matti Vaittinen <matti.vaittinen@linux.dev>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matti Vaittinen <mazziesaccount@gmail.com>,
	Rodrigo Alencar <rodrigo.alencar@analog.com>,
	Joshua Crofts <joshua.crofts1@gmail.com>,
	Kim Seer Paller <kimseer.paller@analog.com>,
	Ariana Lazar <ariana.lazar@microchip.com>,
	Janani Sunil <janani.sunil@analog.com>,
	Angelo Dureghello <adureghello@baylibre.com>,
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/5] Support ROHM BD7971x family of DACs
Message-ID: <cover.1796797097.git.mazziesaccount@gmail.com>
Reply-To: Matti Vaittinen <mazziesaccount@gmail.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="yGne2bw8qs0LJkJQ"
Content-Disposition: inline

--yGne2bw8qs0LJkJQ
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Support ROHM BD7971x family of DACs (and fix existing binding doc)

The ROHM BD7971[0-3] are 10-bit DACs which have similar SPI command
logic, channel numbering, and VCC / VFS pin logic with the 8-bit ROHM
BD7970[0-3] family DACs.

Both families use 16-bit SPI transactions where the channel which DAC
word is being set, can be specified by the SPI command. The SPI command
resides in the first half of the transaction, and DAC word to be set
follows. The position of the SPI command and the DAC word differ, (as
does the length of the DAC word).

While adding the support for the new family of DACs, I noticed I had
misread the existing BD7970x family of DACs data-sheet. As a result, the
information about VFS pin usage on BD79702 and BD79703 is incorrect.
First patch in the series is a fix to the binding documentation.

During review for v2, Sashiko pointed out that the dt-binding for the
BD797x0 and BD797x1 allow specifying a vfs-supply, even though the
VFS-pin does not exist on these ICs. The patch 2 tightens the binding
and disallows vfs-supply for ICs with no VFS-pin.

Rest of the patches add support to the BD7971x family of the DACs to the
existing BD7970x driver. The series is based on the v7.4-rc1 + driver
VFS fix, which is identical to the one in the IIO tree's 'fixes-togreg'
-branch:
7b9c4d1c895f ("iio: dac: rohm-bd79703: Fix full-scale voltages")

The driver-fix patch shouldn't be needed for the binding part as I
forgot to fix the bindings at the same time, hence missing it from the
base shouldn't conflict (what comes to the code).

I can do rebasing / split the series as (if) needed.

Revision history:
 v2 =3D> v3:
   dt-bindings:
   - Add new patch to disallow vfs-supply on devices which do not have
     VFS-pin. (Pointed out by sashiko).
   driver:
   - Reword Kconfig title line.

 v1 =3D> v2:
   dt-bindings:
   - Improve commit message to explain why there is no fallback
     compatibles.
   driver:
   - Improve comments as suggested by Andy and Jonathan
   - Fix the subject line for patch 4 (add missing prefixes)

Matti Vaittinen (5):
  dt-bindings: iio: bd79703: Fix VFS explanation
  dt-bindings: iio: rohm-bd79703: Validate vfs-supply
  dt-bindings: iio: dac: Add ROHM BD7971x
  iio: dac: rohm-bd79703: Avoid copying chip-data
  iio: dac: bd79703: Support ROHM BD7971x DACs

 .../bindings/iio/dac/rohm,bd79703.yaml        |  37 ++++--
 drivers/iio/dac/Kconfig                       |  12 +-
 drivers/iio/dac/rohm-bd79703.c                | 120 ++++++++++++++++--
 3 files changed, 142 insertions(+), 27 deletions(-)


base-commit: 0723d51fa973f0204e1c436c08a784b7b1cca795
--=20
2.56.1


--yGne2bw8qs0LJkJQ
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQEzBAEBCgAdFiEEIx+f8wZb28fLKEhTeFA3/03aocUFAmsY9S8ACgkQeFA3/03a
ocUB3wf9FDBsBhFtjtb4zeV9JGkhbWDpGqSno8+JMbdVqUtmh8+EYa0EITe/V8hT
x+THg4e50OPNAPZ2D3T4BDy7Dccb+uAIDzkEYCXqyRD54cHE/dnAjs7zcfmRTosO
e/KRN/MEYvirExMG/yOLEl2irB9tAB4eiJGOjkXZ1ki4qD4BPt9ULlmixunc+V0c
h/I8WYusgjf7sMWMs1Tewv6kqzpUQC56HPpx0KiFEJewDvb8LsIikjHdP73mWP6W
UJWXl1SKX4e3+vGhVKHtaUvbNJkQzTZewgJhcvI3FZebRVN0OVexngrdEEUWX9FR
bYhfSUoga46V6a5FQCfzcZ/soPgilw==
=Mf3r
-----END PGP SIGNATURE-----

--yGne2bw8qs0LJkJQ--
