Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798910774;
	b=qgh0/P7LRSa/BMG7HcSByTnpeSDyT6eCemHy92zGiku+TwWCvzxsKqiAL4LUJOTODajq
	 PbTSDfYcjJlEmgXAcmso2pHB101AiQ5kJ8I8T7hPFTgj+FicMeIxINZUxDwXq1qGY+ZpW
	 azNioPR4JAWbawvaHWOGh46iGrACkf6Ja2Zvf4nxlju3b62Gxg4wHv6TYYYoNccfZZ6Rj
	 WwIrVNPYHoWEMxowslfO3wODzDbezmzhAFP9KIku7K/MNCrYPjh3tVvRjWAtupl679i4G
	 GMZo25RtQAjF6MALQUYBwD+R6AMsbGUaflYaigoxpDRjega8GkIOswk1gzb7KNEGtXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798910774;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=OSsZP0jtffFrNjQFNwdAkVGC5O+gjaeyk+LHAPcPUnA=;
	b=BkDf+cpbmxQRN1jmW1rnRdJ6s+eIX/PoS/PmfS32/DOXerTgic/ASjAxqWptTtvKH6uc
	 8Wv7n7kI4GMNg6gqOQOVRs4e2Ysz7XWO7TWprxZUeOAxXnSb6HZLXOlGQDyK9gu/N9O6o
	 tI87x5KuPlP4jqK5TY6qBNjfuWER0HHbL+CcF+P7Q+Z1pJnGgOw98CJNk4t4zAFcr5HLi
	 R8XawwWP4QaCpXt9/xB330lAfOMAJaNVGfnBdjb/Hnbjt6IkepD3STPsD8E6LKbZGrwtx
	 t5BlyCn2ptsCcNZUioJgWdLt+5uUPiDL+/Me6pHRNr0bqrnTQB23SlgpyPJP+BxfRmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LhYKTj7F;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FF5C606A31F
	for <linux-iio@vger.kernel.org>; Sat,  2 Jan 2027 17:26:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LhYKTj7F
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798910774;
	b=CzrAKSviUj9/YNPROJydPQe2CK2MAJ+d+IAP73eZ5RTMWKZCa6FBdLQFexig5B2VTcZu
	 QmWI88IvWuXBufLmyNeKNFJ5os5Btr2u6Bl0fAZtaQrZeViSpW3zLn2iL94BaJ9anTOf6
	 05xoGiGoognL5haifY1/uvd5Pzvkq4MUW/MbcC2Vd8V8m1rDpi86N+Fs0aueRAOzfVDV0
	 5jTyblbHsI2eu81KLu6noivxktfiI6a/LKISpTvl20BVga8Jps1Pe2ngipKtGA+23SweP
	 6Pi3jz5FFeFesE3eAuwl1RosMMzKGVINLHK4FsTl+og5Pp9HYSdSa1GgvIodzEyHLEw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798910774;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=OSsZP0jtffFrNjQFNwdAkVGC5O+gjaeyk+LHAPcPUnA=;
	b=v94Nn338scezzaBYJwD8LeOY7QMVT5E8tqqxMjykidSTMW2gyumaj/vtmtjsdn6EXCcq
	 kLgMvpW86MB/nNRvgXXEuNIiz+XM60+4Z0SKZs0hg/E+N4IzQtPYeQJRFW6K3qU7U057J
	 RjcVqq9GyX3qDiYduu0GsjJ+uPJsJ9exGOjL6FPvRpXx31/0Wlfbxbeoe04t1dxL3HhuW
	 UvCgRphZr3qKAw3HlkP4a4lhWYW/zLr8JGcKt7W7HnsDxX3PnctoTG5cY2lhycAi9N+wN
	 XOe5Zyp7GZ/WJb/zGn4UU8e/LFqHyvtt7EHi9ZQXs4Y6zsA5988AAVIB/I0M2YfFnKw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8EE021F000C4;
	Sat,  2 Jan 2027 17:26:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798910774;
	bh=OSsZP0jtffFrNjQFNwdAkVGC5O+gjaeyk+LHAPcPUnA=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=LhYKTj7F2D+xeILmJ1UIQsvN0zxvEyGQWe3sC7ZdJg+EQGqfQmxHc+Kpo6c3B7n/V
	 gnHdonMJVpOwk7qjRsG/niAIAEHOWJPtKZ/bfKaq6pz2VDWuqDApxi/AGEyVBQtnKf
	 1SSGF+ee/5m2ZBl2T1RiMU1Q0QywjuJX9bANWpcJ5hsbmzgrD8+0r/Fhf4EMajC6T8
	 BEqchtcQby3KvHoT9lgXg6aQIqd++Okx/HCd2bLLohgNbFu1h6bN8Zrhi5WlAmThbj
	 W4mqG62iMW3HyeM7O4anqsUpdaBYZCHYGEMbmCbL6kE5dzOMYfBs74SKOqRmXfbpXQ
	 /fYLI2cjBb72Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DE52C59679;
	Sat,  2 Jan 2027 17:26:12 +0000 (UTC)
From: Joseph Morse via B4 Relay <devnull+still_.mailum.com@kernel.org>
Subject: [PATCH 0/3] iio: use guard(mutex) and scoped_guard() for locking
Date: Sat, 02 Jan 2027 12:25:48 -0500
Message-Id: <20270102-iio-guard-mutex-series-v1-0-53fb28228eef@mailum.com>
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
X-B4-Tracking: v=1; b=H4sIABwzOWsC/yXMQQqAIBBA0avErBswo8KuEi3MpppFGloRiHdPa
 vkX70cI5JkC9EUETzcHdjZHVRZgNm1XQp5zgxSyE5WQyOxwvbSfcb9OevD3KGvVNa3RUy0UZHx
 4Wvj5xsOY0guyDWfHaAAAAA==
X-Change-ID: 20270102-iio-guard-mutex-series-239756cab309
To: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
 Andy Shevchenko <andy@kernel.org>, Andreas Klinger <ak@it-klinger.de>
Cc: linux@analog.com, linux-iio@vger.kernel.org, 
 Joseph Morse <still_@mailum.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798910767; l=863;
 i=still_@mailum.com; h=from:subject:message-id;
 bh=rVCp+fq4c4OVPAPSxMPebb7hSjKeoXjAjsI12HO0LG4=;
 b=77Q4FTTeQ7ZoJQHPx5mSLWaFFaZT7/ZeDfxaAyQ1/IflHsh3Olod42UUVt6TB5FFy+xSRN2tm
 1lmovRWJ1WgAqFSnf6bNtbdKemTKIxIAPGl/m0fwvJCCsScq506oQT2
X-Developer-Key: i=still_@mailum.com; a=ed25519;
 pk=d7bcGc+qnTDxWd1aJoR3V3NFdLQI+2CPCFcfY0+641o=
X-Endpoint-Received: by B4 Relay for still_@mailum.com/default with
 auth_id=2077
X-Original-From: Joseph Morse <still_@mailum.com>
Reply-To: still_@mailum.com

Convert manual mutex_lock() and mutex_unlock() pairs in three IIO
drivers (hmc425a, ad2s90, and srf08) to guard(mutex) and scoped_guard().

Signed-off-by: Joseph Morse <still_@mailum.com>
---
Joseph Morse (3):
      iio: resolver: ad2s90: use guard(mutex) for locking
      iio: proximity: srf08: use guard(mutex) and scoped_guard() for locking
      iio: amplifiers: hmc425a: use guard(mutex) and scoped_guard() for locking

 drivers/iio/amplifiers/hmc425a.c | 42 +++++++++++++++++++---------------------
 drivers/iio/proximity/srf08.c    | 27 +++++++++-----------------
 drivers/iio/resolver/ad2s90.c    | 12 +++++-------
 3 files changed, 34 insertions(+), 47 deletions(-)
---
base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
change-id: 20270102-iio-guard-mutex-series-239756cab309

Abra cadabra,
-- 
Joseph Morse <still_@mailum.com>


