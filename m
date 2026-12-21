Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797888658;
	b=A1e0l6+UDpFx4Hi0RFtqDgznhf2j/eMLSOMl+jKFWF2u2qCCfoEixm4hAwzq2cJIC5L8
	 ebkuvf5OrIiQxWGgpZ19wK3nNf1l03mtOuedlF7tdihTvgEBe42SufIzt0BDASu4pdV3Z
	 5Zew9VwOEEtwRQ8/GFHuErKZFUpG3+QY9fipgpd88VjSTJRm/DoxUWbpmVA9TAROmKAtM
	 Lbo/lOdTfCc1c1UnroQc4WErv0jmklbfQ9MzT7LNVQeigdn3GHcvyIkmtrlh4NJVf57Fl
	 XbgCo8vmzQCkk75NLVGZzG4CXsKboFg/qnr/grAAW7MeQmow8eprSlWdIAr7/vTG0BA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797888658;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vRNzo60R4Za9N4ONFtGTxR07eIMxEs1dYVYl+HUq8+E=;
	b=y8BLCEB9H9bnkFMp1LhL6j2kZ/tEyD1ZgQZnECtlTXrEAfAzKZ7GO5i336WSY3D9I31W
	 KrIbc2TU3StZ3u0R/aLCzxda0AIUj6SRpe0f8lh3F0l0DvtUe+fETqeKKIgvTfSOUDMrV
	 D7MhhK0nDUbBnPcySW9tIemrEZTq1yk3BKhhDm5YuJzl1J3IW2wszuUSG0efW+XyoiwVx
	 tvFJ3y8bZXgiUXBeFlWRjUCYOcibXoferxapieU7Rnsns/d2i3+J1c391IN6WMSCmZCu3
	 wW+b6lkl15lkk7nhNMxaoj+qQFYK9fvvV3GrXNMWRBT5x0Grr8HGsG2PEDO5FJiplHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jRXxYNj3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDE7C606A33D;
	Mon, 21 Dec 2026 21:30:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jRXxYNj3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797888658;
	b=K1GPE1wlRUwjg2VliQJmKa2d3BhWTIP2pLN1LC4sjc5mcorFmbj1c+lnC7ngCts6ySHV
	 Z3DhuuQHUlzedpdrKjQbsDsht+a27Nn6clNYGHGPn6WStzikwxP6N7UWvyD/AORsSNYmA
	 ORDOp6thqqtFyXF4NBLKWwFk2etg21gyAWhD5qdLY2+GJbqByGWUmDVhB4ohjHjNVTLwH
	 k2YmWB5aXj27THJegXU34cHKTvBWa6VKmC3Qqb4+avckUoygYlyYELlDsi7oEkbpZzJSv
	 03gb514hHj2kuXfqsK6ih9EXkNotxnTlwU7ILf1zASBj/5h9AjkhwFC6XQZgvvGyZnA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797888658;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vRNzo60R4Za9N4ONFtGTxR07eIMxEs1dYVYl+HUq8+E=;
	b=U/avZHzn548z4aepxLnwdiO1KKuaWFUFrNgJk+T7SAd+2kvwqFu/oSkacmuivNAc7Eib
	 n5CkPgWvnJHpL84Jrd68Cmbki85Icvc6dS45IOf3kVbsP31IQh2B63phx0CAsajwJu/7W
	 O2RkJnF5sxzaiI0dmU124wVIfqzR0Vo43wK6Qde/cylpV7h921UpxIJKGeexFV+H6yrDq
	 29kQF3km5nm/mg6FtDGbJuzO9mQRqwIJOr99UzxLtk3K6Y8LqyR2IcZw1Aq758/imGwf5
	 +HZxAbGVaFC+trcS5IkOf1Nl0ZkcwEWZZC6meqNRk6hHNcJUju+KHciJADp9YJr15Bg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7A6B01F000DA;
	Mon, 21 Dec 2026 21:30:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797888658;
	bh=vRNzo60R4Za9N4ONFtGTxR07eIMxEs1dYVYl+HUq8+E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jRXxYNj3nfNins0dIkgfnNQlABbvt0jECnTRQznFcVGWLNt8UPL1EIC8u0a1Q+K0i
	 lPZuUHHNVDlundFN9qPaK5eUiz9R16kWqHKa2wIOncBk71jTf7QDBqT0s/LNERBsfu
	 aqPIVi8OzSGwIsutCOnp2CjE0rCvpzwli9tswYj7PeCIckjkykow5uMd9Rkx4hVqJs
	 RD8wUDXQr8gbYqZ+vYz7NHpD0DPwaUn0Ll7woqT3DvTcLVq6Bwf76zOHcPzWr6eB6z
	 Sq8jBIgjyudfyontzfkTaPTaszskOCfPKEZLcaMuwivW7KKfmOQxw//TDKnjUKhuDl
	 mSNHKKAl9MzwA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0B77C56485;
	Mon, 21 Dec 2026 21:30:57 +0000 (UTC)
From: Fabio Forni via B4 Relay <devnull+development.redaril.me@kernel.org>
Date: Mon, 21 Dec 2026 22:30:53 +0100
Subject: [PATCH v3 1/2] drivers: core: platform: Add
 platform_get_match_data() helper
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
Message-Id: <20261221-iio_rescale_platform_ids-v3-1-e4e6dc9f15b3@redaril.me>
References: <20261221-iio_rescale_platform_ids-v3-0-e4e6dc9f15b3@redaril.me>
In-Reply-To: <20261221-iio_rescale_platform_ids-v3-0-e4e6dc9f15b3@redaril.me>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
 Johan Hovold <johan@kernel.org>, Peter Rosin <peda@lysator.liu.se>, 
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: driver-core@lists.linux.dev, linux-kernel@vger.kernel.org, 
 linux-iio@vger.kernel.org, Fabio Forni <development@redaril.me>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2676;
 i=development@redaril.me; h=from:subject:message-id;
 bh=Lb4nzkFCUv4x11w+gYD08L26ew1v97I1Fff8aWC5OjQ=;
 b=owGbwMvMwCXWeKho1tqFWemMp9WSGLI1Z02459p592E4S/UrSYnZXMYmcwIXH96x/9vZhZtCN
 vLHFNyp6ihlYRDjYpAVU2T572S0qdvMxOhWv0QtzBxWJpAhDFycAjCR20cZ/gd2ChxlK/F/Vuo4
 69vn6TJWGz5FOE8xDuZ3CGn7E1l39jvDX7k172d/2/Vshpztk8WqPQbTYw/uk5vxzeXz0YADLN2
 6XLwA
X-Developer-Key: i=development@redaril.me; a=openpgp;
 fpr=FF4232B28B363432DA8F187D81C2729AADA16A67
X-Endpoint-Received: by B4 Relay for development@redaril.me/default with
 auth_id=1033
X-Original-From: Fabio Forni <development@redaril.me>
Reply-To: development@redaril.me
Content-Transfer-Encoding: 7bit

From: Fabio Forni <development@redaril.me>

device_get_match_data() retrieves driver data through the device's
fwnode. However, software nodes don't implement
fwnode->device_get_match_data(), so for a platform device that is
dynamically instantiated, device_get_match_data() is of no use.
platform_get_device_id() can be used instead, but this doesn't make the
driver code abstract enough.

Add the platform_get_match_data() helper, so that driver data can be
retrieved from platform_device's fwnode *or* device_id as a fallback.
Similar helpers exist for other subsystems, like
spi_get_device_match_data() and i2c_get_match_data().

Signed-off-by: Fabio Forni <development@redaril.me>
---
 drivers/base/platform.c         | 28 ++++++++++++++++++++++++++++
 include/linux/platform_device.h |  2 ++
 2 files changed, 30 insertions(+)

diff --git a/drivers/base/platform.c b/drivers/base/platform.c
index 3593d45f4a7a..a896ffcff8d0 100644
--- a/drivers/base/platform.c
+++ b/drivers/base/platform.c
@@ -1090,6 +1090,34 @@ int __init_or_module __platform_driver_probe(struct platform_driver *drv,
 }
 EXPORT_SYMBOL_GPL(__platform_driver_probe);
 
+/**
+ * platform_get_match_data - get match data from fwnode or device ID
+ * @pdev: platform device to get data of
+ *
+ * Get match data from fwnode if available, otherwise get match data
+ * from pdev's platform_device_id->driver_data. driver_data is
+ * cast into a void* pointer.
+ *
+ * Return: match data, or NULL if no match data is available.
+ */
+const void *platform_get_match_data(const struct platform_device *pdev)
+{
+	const struct device *dev = &pdev->dev;
+	const struct platform_device_id *id;
+	const void *match;
+
+	match = device_get_match_data(dev);
+	if (match)
+		return match;
+
+	id = platform_get_device_id(pdev);
+	if (!id)
+		return NULL;
+
+	return (const void *)id->driver_data;
+}
+EXPORT_SYMBOL_GPL(platform_get_match_data);
+
 /**
  * __platform_create_bundle - register driver and create corresponding device
  * @driver: platform driver structure
diff --git a/include/linux/platform_device.h b/include/linux/platform_device.h
index 3bd0f1f0d870..426148768b38 100644
--- a/include/linux/platform_device.h
+++ b/include/linux/platform_device.h
@@ -326,6 +326,8 @@ static inline void platform_set_drvdata(struct platform_device *pdev,
 	dev_set_drvdata(&pdev->dev, data);
 }
 
+const void *platform_get_match_data(const struct platform_device *pdev);
+
 /* module_platform_driver() - Helper macro for drivers that don't do
  * anything special in module init/exit.  This eliminates a lot of
  * boilerplate.  Each module may only use this macro once, and

-- 
2.56.1


