Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795997627;
	b=T7B7X+whL4bYiEPseIULBu0ymgbe+EveIGwWG44FiGK2r2Ag2hq3nfiJC2Htz5U6Ukbu
	 PZZSDUUuHOecLCIS/kA+Euefs1mBJ9qZirPD/JNbgodsEJwqPPaicyaAVayfVi5mGBwYy
	 vpJqbblciI8rz6QMWYUb00c8bR+4Y0erpvIyv4yH28OQmweC9tzZ4MLkWYwf4B6wh6HXH
	 8GiKyG/IHZ7JikdUj2gkThUjbOLX/48VCwg3p0zJHzrquxj3b9lvm6cuTu2Uk7hI5mX0v
	 SC4v12kC34ATyO8JDnne2LLRpsPCQ+PkTEPsIHajP/l8sL8vXfm2klf8EQXw2j6cCIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795997627;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ZgUAT8bBiX6K1N2pNcJv5FcqBcnHXSbfyIV4LPTeIIQ=;
	b=SEwSAn/n1Jo6g99lQ6cB/IpGtN3BlV+YtxhvboeiwiS+0NQemfUAFVD973M7phqO31CN
	 kx6dJyG66Y2cn6aKed9lMQS1Q9Zu04HNkLVGBBYbrNZtKxb6NiP5NWD9nqQ8JsMPMlhCC
	 lXhM3hQf9rEhgNUxCZS7dv7p9c3HDiNuvLOfqEjoK9UlFte0nYpJlrZ+XAEVPDrLmigKx
	 ExPXpaUELX1r1zEbduVkzsB3JgHOZP9ZwWb85BBZKtZ8eUzKH8mIuupWdWvYntA5wySca
	 08/MQFexdPlc53XJSYXPLcoFpTCAGF6Vm+gmWAlw58cvxXZNLDHYeNMmkKGfqhm3Y2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B1KL8kkc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63BF8606A31C
	for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 00:13:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B1KL8kkc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91E181F000C1;
	Mon, 30 Nov 2026 00:13:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795997627;
	bh=ZgUAT8bBiX6K1N2pNcJv5FcqBcnHXSbfyIV4LPTeIIQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=B1KL8kkcNAgLf6sLiH+M2OOhedbCbUQ12/g0+FN69Fv+08GF6iQENzEZAAR5zuriF
	 c1l7KSXKoAk7nzaRkbCR9OYvh4YrKZqDpsrKz6d/Mt6MWhh3GgBUekgM6mv7AAa4sv
	 c6E2L23JL1dKCAQ/REEbo26llLnFyWgHwKzh/uYDYdncWE7wnPw9yz/Uhwwgp+vvZS
	 YU4nk4wur8v8FshMcmKgYzjZ/bFRS4MEd9bo9uOmduApmRf4qYYJ7XEUaWpwmNoRKN
	 6TftZYDJZBhiniM5hDtJn4rZXhOnzXSf701Ub0wgLjAB/XT8qLy7C7eVTk8GPnizdl
	 czId1DLwlRs8w==
From: Jonathan Cameron <jic23@kernel.org>
Date: Mon, 30 Nov 2026 00:13:28 +0000
Subject: [PATCH 03/15] iio: core: allow writing the current trigger when it
 is immutable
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
Message-Id: <20261130-messing-immutable3323-v1-3-f44aa3082603@oss.qualcomm.com>
References: <20261130-messing-immutable3323-v1-0-f44aa3082603@oss.qualcomm.com>
In-Reply-To: <20261130-messing-immutable3323-v1-0-f44aa3082603@oss.qualcomm.com>
To: linux-iio@vger.kernel.org, linux@analog.com, 
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Radu Sabau <radu.sabau@analog.com>, Song Qiang <songqiang1304521@gmail.com>, 
 Siratul Islam <siratul.islam@linux.dev>, 
 Lorenzo Bianconi <lorenzo@kernel.org>, 
 Alisa-Dariana Roman <alisa.roman@analog.com>, 
 Ramona Bolboaca <ramona.bolboaca@analog.com>, 
 Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>
Cc: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1811;
 i=jonathan.cameron@oss.qualcomm.com; h=from:subject:message-id;
 bh=/eYSiAuIhLVhFU6MBfy9XLQs8URX+9j7TRCibEhLxS0=;
 b=owEBfwKA/ZANAwAKAVSFNJnE9BaIAcsmYgBrDL+wce99HxllseMpYQKmGOGC4n8b3/tcfkLul
 +2h/jfr4PyJAkUEAAEKAC8WIQRuKWazh4QGUpEmgbFUhTSZxPQWiAUCawy/sBEcamljMjNAa2Vy
 bmVsLm9yZwAKCRBUhTSZxPQWiNWWD/9AU0Z5azrzb0+3MjydS/hr4PNte2x6KkBZ/C30jUT4yH6
 OEtpiJmSog47D9uLqfpT3iOV1XSNLUDIARVpDciJsRETA1stoaGESrWArzVzHAudTQI5ncSXhf3
 nZldFHOPe7QrVR5Fc9hFGlvATuCVtI4g25fu+v+1Y/7KRKVTHjMDxBVnjPYTli8zVeaIqSHDKMG
 fjnqbM0NbKJKYWteZkrgkHLqgDshYgx9I4G2ZsPFmrA7afNY5tj+2m89gdT2FA/NkQDaYOHw3ss
 /4aO0IWMdYGOCACVrTyjCN03xIqA7BWqRO/AqpmmnZIi+gCdroJhwnnSV2bYtgt2AlKtQTjo8gO
 LQ32QiqsJ2BGXSTuAiIxBEhNodm9Nzu5HVWt0wSNDFYrbmBbsAya8gt3CXEtaw01jXTYZNgZmQv
 /ValjKv2Fe+XUbq17wyVWeecrD7lq8HwCCogI0rEctncsv6Fne0wGq3XlSXOV4MGrPj5F8oKgd3
 rdzD9TnFHpl4fLTvRlPK0wfY04lSteT8zyJRHuwOLB3IZIp5i1uBZwqe//UitZ6YuQgFJhCzzHH
 4zKFydpH6XtMLrf/naqtMPNeWU4b3oan+/mDfdMozgEd8IIjxTIXP/fGYYmVyMpNPfLa4Cf6rS+
 JR9P+jsY6eKvK4fh1ouSvWD6oxkj8XR/9LldQwA==
X-Developer-Key: i=jonathan.cameron@oss.qualcomm.com; a=openpgp;
 fpr=6E2966B387840652912681B154853499C4F41688

From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

current_trigger_store() rejects all writes with -EPERM if the trigger
has been made immutable, including writes of the name of the trigger
that is already set.

Only reject writes that would change an immutable trigger. Whilst this
is a nice usability improvement on its own. It also ensures that
drivers can use an immutable default trigger in place of a
validate_trigger() callback without breaking such userspace.

Note that such a move from validate_trigger() allowing only a single
trigger provided by the same driver, to an immutable trigger has
 the visible side effect that the trigger can no longer be cleared.
It seems unlikely that any userspace relies on that behavior.

Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---
 drivers/iio/industrialio-trigger.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/industrialio-trigger.c b/drivers/iio/industrialio-trigger.c
index 5cff1bbeae2f..62adbbeb36f2 100644
--- a/drivers/iio/industrialio-trigger.c
+++ b/drivers/iio/industrialio-trigger.c
@@ -470,8 +470,6 @@ static ssize_t current_trigger_store(struct device *dev,
 	scoped_guard(mutex, &iio_dev_opaque->mlock) {
 		if (iio_dev_opaque->currentmode == INDIO_BUFFER_TRIGGERED)
 			return -EBUSY;
-		if (iio_dev_opaque->trig_readonly)
-			return -EPERM;
 	}
 
 	trig = iio_trigger_acquire_by_name(buf);
@@ -480,6 +478,13 @@ static ssize_t current_trigger_store(struct device *dev,
 		goto out_trigger_put;
 	}
 
+	scoped_guard(mutex, &iio_dev_opaque->mlock) {
+		if (iio_dev_opaque->trig_readonly) {
+			ret = -EPERM;
+			goto out_trigger_put;
+		}
+	}
+
 	if (trig && indio_dev->info->validate_trigger) {
 		ret = indio_dev->info->validate_trigger(indio_dev, trig);
 		if (ret)

-- 
2.56.1

