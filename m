Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795972250;
	b=HDcMS2Avs3sUeNU7xyQ0agZocTsdzffJNCmITKhY4426noxoWKo+3eTzxAfXxgZgyuZG
	 qhEJsoiSpwjt8JpHnbhcMxXQz9OEEgX46aEKa3eciwSUXZ8g+sa+J/sfKNMjHkxFbHqYg
	 B5AU5s4oxLEnpPaGnr5hJ/g9ix1sTc0QvThrCuyysXDRSsArOE2Xp4ejqOLK2zdJ3jsfv
	 LjuMKG8wb2fdeFQqW4t8t1yaXYDo99/pmHylB95hbGfSJ4ecPTiuFnO+y5kaeyXIaqXdU
	 MJhe+Hw1n5fTqnlWfCLSABDidvcRhDxRoJ/FKLn6vQXrjj47XaVzcOOgfBsAm31ltTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795972250;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=dv0GsCFFv/rEz2jZQGkAa5/jlCyHjMjnbQ3Us8h1RCk=;
	b=XGrNLB0uZXOvVFl4AO+K/zH1gE1LIjZhqUxmS639+3AdwKDFsLBSDEuC+MmmgyDjNnFj
	 I62kvypJuACjZI8NvKl5H29OVTtwcqvmsqud3P/rjhyvcB26jpBOwUnxjQPZh0I2nUqB6
	 tCjEPhdwNcJQizR75pAlRvtnWQdBQ/Y5rzITuOXM+IEt1lA1Am8xQjs/wyqzgQyzy80Ku
	 6va7eic01mCvvJO23YDCn3/n//hjfJjJ/JzCOZXU0EZPfk2eQeqkdrTxAEhonhdCbUNvy
	 mgFOJo1YG1GsvIkLBshFZl+q6bdavcyl0+deemkSksH/MjObqKlt5wr0dt9z36r25Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o1YTnMyJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40FB9606A31C;
	Sun, 29 Nov 2026 17:10:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o1YTnMyJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89DF01F00896;
	Sun, 29 Nov 2026 17:10:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795972249;
	bh=dv0GsCFFv/rEz2jZQGkAa5/jlCyHjMjnbQ3Us8h1RCk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=o1YTnMyJYu2Kx1FnPd6PAD+dTFRImXdz2CWCKkIZs57cBSAYT7AjZdv0Lq3SrJ0kA
	 b3fx+hpU0X/OHwMRrZxO8POPLk1/4B7vv9I/E3wK8JLbtIrTJ9gsn+KdgKziv8k15W
	 UXdLKmi+7viMWaT3i4MdOGaFhJgUVlnB2XYMChX2YWshuM36j5ASAJHZ/RZVyYyk7s
	 zvDVqEx9cNw+D3l6PFx1dMVxFNozz5DlIP+3tuE6B+S3x7pbLTf3S14kshxyZV2SH5
	 dsDifr5n0DpFb/E4GJxmtdm4BZWIfzzOHwO7GR1JKC8Xs8tmlJPRlmR6shVOsBbIG9
	 yLfqCRj1+ic7w==
From: Mike Rapoport <rppt@kernel.org>
To: Pasha Tatashin <pasha.tatashin@soleen.com>,
	Alexander Graf <graf@amazon.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	David Matlack <dmatlack@google.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>,
	kexec@lists.infradead.org,
	linux-mm@kvack.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pci@vger.kernel.org
Subject: Re: (subset) [PATCH 0/6] kho: housekeeping
Date: Sun, 29 Nov 2026 19:10:35 +0200
Message-ID: <179597220659.115987.4105340839208849041.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261127122536.3708770-1-pratyush@kernel.org>
References: <20261127122536.3708770-1-pratyush@kernel.org>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

From: Mike Rapoport (Microsoft) <rppt@kernel.org>

On Fri, 27 Nov 2026 12:25:26 +0000, Pratyush Yadav wrote:
> From: "Pratyush Yadav (Google)" <pratyush@kernel.org>
> 
> Hi,
> 
> This series is a collection of miscellaneous cleanups for KHO. The
> patches are all independent of each other for the most part. They are
> kept in a series mainly to keep things easier to track and manage.
> 
> [...]

I applied the first 5 to liveupdate-7.5 branch of liveupdate/linux.git tree,
thanks!

[1/6] kho: build KHO objects into a single kho.o
      commit: 3c7a9caf484ed44c71101eb27b63147bb2d0fb74
[2/6] kho: use acronym for KHO .c files
      commit: 50ae3858fa14e2e2f9886d77bd3bb9239e802043
[3/6] kho: move kho_{block,radix_tree}.h into include/linux/kho/
      commit: 419644f1b6e4c660bf27c7afc6e166347ba73458
[4/6] kho: use unsigned long for kho_preserve_pages() and co when KHO=n
      commit: a671e49e2b950ec9ba054ebe53fb9ec372ad3cfa
[5/6] kho: fix kernel-doc return for kho_alloc_preserve()
      commit: 89b624f9d2f0344500bbea673ca15f3fc3d7ec61

tree: https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux
branch: liveupdate-7.5

--
Sincerely yours,
Mike.

